import "package:flutter_test/flutter_test.dart";
import "package:in_app_purchase/in_app_purchase.dart";
import "package:shared_preferences/shared_preferences.dart";
import "package:bpt121_app/services/purchase_service.dart";
import "package:bpt121_app/services/storage_service.dart";

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final service = PurchaseService();

  PurchaseDetails event(
    PurchaseStatus status, {
    String productId = PurchaseService.fullAccessProductId,
  }) {
    return PurchaseDetails(
      productID: productId,
      verificationData: PurchaseVerificationData(
        localVerificationData: "test-fixture",
        serverVerificationData: "test-fixture",
        source: "unit-test",
      ),
      transactionDate: null,
      status: status,
    )..pendingCompletePurchase = false;
  }

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    service.onPurchaseSuccess = null;
    service.onPurchaseError = null;
  });

  tearDown(() {
    service.onPurchaseSuccess = null;
    service.onPurchaseError = null;
  });

  test("Expected purchased product grants premium", () async {
    await service.handlePurchaseUpdatesForTesting([
      event(PurchaseStatus.purchased),
    ]);
    expect(await StorageService.isPremium(), isTrue);
  });

  test("Expected restored product grants premium", () async {
    await service.handlePurchaseUpdatesForTesting([
      event(PurchaseStatus.restored),
    ]);
    expect(await StorageService.isPremium(), isTrue);
  });

  test("Unexpected purchased product cannot grant premium", () async {
    await service.handlePurchaseUpdatesForTesting([
      event(PurchaseStatus.purchased, productId: "wrong_product"),
    ]);
    expect(await StorageService.isPremium(), isFalse);
  });

  test("Unexpected restored product cannot grant premium", () async {
    await service.handlePurchaseUpdatesForTesting([
      event(PurchaseStatus.restored, productId: "wrong_product"),
    ]);
    expect(await StorageService.isPremium(), isFalse);
  });

  test("Pending purchase cannot grant premium", () async {
    await service.handlePurchaseUpdatesForTesting([
      event(PurchaseStatus.pending),
    ]);
    expect(await StorageService.isPremium(), isFalse);
  });

  test("Canceled purchase cannot grant premium", () async {
    await service.handlePurchaseUpdatesForTesting([
      event(PurchaseStatus.canceled),
    ]);
    expect(await StorageService.isPremium(), isFalse);
  });

  test("Failed purchase cannot grant premium", () async {
    await service.handlePurchaseUpdatesForTesting([
      event(PurchaseStatus.error),
    ]);
    expect(await StorageService.isPremium(), isFalse);
  });

  test("Existing premium survives failed purchase", () async {
    await StorageService.setPremium(true);
    await service.handlePurchaseUpdatesForTesting([
      event(PurchaseStatus.error),
    ]);
    expect(await StorageService.isPremium(), isTrue);
  });

  test("Existing premium survives canceled purchase", () async {
    await StorageService.setPremium(true);
    await service.handlePurchaseUpdatesForTesting([
      event(PurchaseStatus.canceled),
    ]);
    expect(await StorageService.isPremium(), isTrue);
  });

  test("Existing premium can restore without store access", () async {
    await StorageService.setPremium(true);
    expect(await service.restorePurchases(), isTrue);
  });

  test("Repeated successful events notify only once", () async {
    var notifications = 0;
    service.onPurchaseSuccess = () => notifications++;

    await service.handlePurchaseUpdatesForTesting([
      event(PurchaseStatus.purchased),
      event(PurchaseStatus.restored),
    ]);

    expect(await StorageService.isPremium(), isTrue);
    expect(notifications, 1);
  });

  test("Store error produces controlled error code", () async {
    String? error;
    service.onPurchaseError = (value) => error = value;

    await service.handlePurchaseUpdatesForTesting([
      event(PurchaseStatus.error),
    ]);

    expect(error, "store_purchase_unavailable");
  });
}
