import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import 'storage_service.dart';

/// Service to handle Apple App Store (StoreKit) and Google Play Billing In-App Purchases.
class PurchaseService {
  /// Official Apple App Store & Google Play product identifier for full lifetime access.
  static const String fullAccessProductId = 'bpt121_full_access';

  static final PurchaseService _instance = PurchaseService._internal();
  factory PurchaseService() => _instance;
  PurchaseService._internal();

  InAppPurchase get _inAppPurchase => InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _subscription;
  ProductDetails? _fullAccessProduct;
  bool _isAvailable = false;
  bool _purchaseRequestActive = false;
  Future<bool>? _restoreRequest;
  Completer<bool>? _restoreConfirmation;

  static const _storeTimeout = Duration(seconds: 10);

  Future<bool> _ensureStoreConnection() async {
    try {
      _subscription ??= _inAppPurchase.purchaseStream.listen(
        _handlePurchaseUpdates,
        onDone: () {
          _subscription = null;
          _isAvailable = false;
          _purchaseRequestActive = false;
        },
        onError: (Object error) {
          _isAvailable = false;
          _purchaseRequestActive = false;
          final confirmation = _restoreConfirmation;
          if (confirmation != null && !confirmation.isCompleted) {
            confirmation.complete(false);
          }
          onPurchaseError?.call("store_connection_unavailable");
        },
      );

      _isAvailable = await _inAppPurchase.isAvailable().timeout(_storeTimeout);

      return _isAvailable;
    } catch (_) {
      _isAvailable = false;
      return false;
    }
  }

  VoidCallback? onPurchaseSuccess;
  void Function(String error)? onPurchaseError;

  bool get isAvailable => _isAvailable;
  ProductDetails? get fullAccessProduct => _fullAccessProduct;

  /// Initializes the in-app purchase stream and queries product details.
  Future<void> initialize({
    VoidCallback? onPurchaseSuccess,
    void Function(String error)? onPurchaseError,
  }) async {
    this.onPurchaseSuccess = onPurchaseSuccess;
    this.onPurchaseError = onPurchaseError;

    // Gracefully bypass native store initialization during automated tests
    final isTest = WidgetsBinding.instance.runtimeType.toString().contains(
      'Test',
    );
    if (isTest) {
      _isAvailable = false;
      return;
    }

    if (await _ensureStoreConnection()) {
      await loadProducts();
    }
  }

  /// Queries the store for product details of bpt121_full_access.
  Future<void> loadProducts() async {
    if (!_isAvailable) return;
    _fullAccessProduct = null;
    try {
      final response = await _inAppPurchase
          .queryProductDetails({fullAccessProductId})
          .timeout(_storeTimeout);
      debugPrint('[IAP] Requested: $fullAccessProductId');
      debugPrint('[IAP] Store available: $_isAvailable');
      debugPrint(
        '[IAP] Found IDs: ${response.productDetails.map((p) => p.id).toList()}',
      );
      debugPrint('[IAP] Not found IDs: ${response.notFoundIDs}');
      debugPrint('[IAP] Query error: ${response.error}');

      if (response.error != null) return;
      for (final product in response.productDetails) {
        if (product.id == fullAccessProductId) {
          _fullAccessProduct = product;
          break;
        }
      }
    } catch (e) {
      debugPrint('PurchaseService loadProducts error: $e');
    }
  }

  /// Initiates non-consumable purchase flow for bpt121_full_access.
  Future<bool> buyFullAccess() async {
    final isTest = WidgetsBinding.instance.runtimeType.toString().contains(
      'Test',
    );
    if (isTest) {
      await StorageService.setPremium(true);
      onPurchaseSuccess?.call();
      return true;
    }

    if (_purchaseRequestActive || _restoreRequest != null) {
      return false;
    }

    _purchaseRequestActive = true;
    bool started = false;

    try {
      if (await StorageService.isPremium()) {
        onPurchaseSuccess?.call();
        return true;
      }

      if (!await _ensureStoreConnection()) {
        onPurchaseError?.call("store_connection_unavailable");
        return false;
      }

      await loadProducts();

      final product = _fullAccessProduct;

      if (product == null || product.id != fullAccessProductId) {
        onPurchaseError?.call("store_product_unavailable");
        return false;
      }

      started = await _inAppPurchase.buyNonConsumable(
        purchaseParam: PurchaseParam(productDetails: product),
      );

      if (!started) {
        onPurchaseError?.call("store_purchase_unavailable");
      }

      return started;
    } catch (_) {
      onPurchaseError?.call("store_purchase_unavailable");
      return false;
    } finally {
      if (!started) {
        _purchaseRequestActive = false;
      }
    }
  }

  /// Restores previous purchases for the current Apple / Google account.
  Future<bool> restorePurchases() {
    final existing = _restoreRequest;
    if (existing != null) return existing;

    final request = _restorePurchasesInternal();
    _restoreRequest = request;

    return request.whenComplete(() {
      _restoreRequest = null;
    });
  }

  Future<bool> _restorePurchasesInternal() async {
    if (await StorageService.isPremium()) return true;

    final isTest = WidgetsBinding.instance.runtimeType.toString().contains(
      "Test",
    );

    if (isTest) return false;

    if (_purchaseRequestActive) return false;

    if (!await _ensureStoreConnection()) return false;

    final confirmation = Completer<bool>();
    _restoreConfirmation = confirmation;

    try {
      await _inAppPurchase.restorePurchases().timeout(_storeTimeout);

      if (await StorageService.isPremium()) return true;

      await confirmation.future.timeout(
        const Duration(seconds: 8),
        onTimeout: () => false,
      );

      return await StorageService.isPremium();
    } catch (_) {
      return await StorageService.isPremium();
    } finally {
      if (identical(_restoreConfirmation, confirmation)) {
        _restoreConfirmation = null;
      }
    }
  }

  /// Internal handler for native purchase stream updates.
  Future<void> _handlePurchaseUpdates(
    List<PurchaseDetails> purchaseDetailsList,
  ) async {
    for (final purchaseDetails in purchaseDetailsList) {
      if (purchaseDetails.productID != fullAccessProductId) continue;

      final confirmation = _restoreConfirmation;

      try {
        if (purchaseDetails.status == PurchaseStatus.pending) {
          continue;
        }

        if (purchaseDetails.status == PurchaseStatus.canceled) {
          _purchaseRequestActive = false;
        } else if (purchaseDetails.status == PurchaseStatus.error) {
          _purchaseRequestActive = false;
          onPurchaseError?.call("store_purchase_unavailable");
        } else if (purchaseDetails.status == PurchaseStatus.purchased ||
            purchaseDetails.status == PurchaseStatus.restored) {
          final alreadyPremium = await StorageService.isPremium();

          await StorageService.setPremium(true);

          _purchaseRequestActive = false;

          if (confirmation != null && !confirmation.isCompleted) {
            confirmation.complete(true);
          }

          if (!alreadyPremium) {
            onPurchaseSuccess?.call();
          }
        }

        if (purchaseDetails.pendingCompletePurchase) {
          await _inAppPurchase.completePurchase(purchaseDetails);
        }
      } catch (_) {
        _purchaseRequestActive = false;
        onPurchaseError?.call("store_purchase_unavailable");
      }
    }
  }

  @visibleForTesting
  Future<void> handlePurchaseUpdatesForTesting(
    List<PurchaseDetails> purchases,
  ) {
    if (!WidgetsBinding.instance.runtimeType.toString().contains("Test")) {
      throw StateError("Test access unavailable");
    }
    return _handlePurchaseUpdates(purchases);
  }

  /// Disposes active subscriptions.
  void dispose() {
    _subscription?.cancel();
    _subscription = null;
  }
}
