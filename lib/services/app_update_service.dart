import "dart:convert";
import "dart:io";

import "package:flutter/foundation.dart";
import "package:in_app_update/in_app_update.dart";
import "package:package_info_plus/package_info_plus.dart";
import "package:url_launcher/url_launcher.dart";

class AppUpdateService {
  static const appStoreId = "6824474238";
  static const packageId = "ch.swisstheorie.bpt121";
  static const timeout = Duration(seconds: 6);

  static bool isNewer(String remote, String local) {
    final pattern = RegExp(r"^[0-9]+([.][0-9]+){0,3}$");
    if (!pattern.hasMatch(remote) || !pattern.hasMatch(local)) {
      return false;
    }

    final a = remote.split(".").map(int.parse).toList();
    final b = local.split(".").map(int.parse).toList();

    for (var i = 0; i < 4; i++) {
      final x = i < a.length ? a[i] : 0;
      final y = i < b.length ? b[i] : 0;
      if (x != y) return x > y;
    }
    return false;
  }

  static bool appleUpdateAvailable(
    Map<String, dynamic> data,
    String installedVersion,
  ) {
    final results = data["results"];
    if (results is! List) return false;

    for (final item in results) {
      if (item is Map &&
          item["trackId"].toString() == appStoreId &&
          item["bundleId"] == packageId &&
          item["version"] is String) {
        return isNewer(item["version"] as String, installedVersion);
      }
    }
    return false;
  }

  @visibleForTesting
  static Future<bool> Function()? testCheckOverride;

  static Future<bool> check() async {
    final override = testCheckOverride;
    if (override != null) return override();
    if (kIsWeb) return false;

    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        final info = await InAppUpdate.checkForUpdate().timeout(timeout);
        return info.updateAvailability == UpdateAvailability.updateAvailable;
      }

      if (defaultTargetPlatform == TargetPlatform.iOS) {
        return await _checkApple().timeout(timeout);
      }
    } catch (_) {
      // An unavailable store or network must not block learning.
    }

    return false;
  }

  static Future<bool> _checkApple() async {
    final client = HttpClient()..connectionTimeout = timeout;

    try {
      final info = await PackageInfo.fromPlatform();
      if (info.packageName != packageId) return false;

      final country = PlatformDispatcher.instance.locale.countryCode ?? "CH";

      final uri = Uri.https("itunes.apple.com", "/lookup", {
        "id": appStoreId,
        "country": country.toLowerCase(),
        "entity": "software",
      });

      final request = await client.getUrl(uri).timeout(timeout);
      request.followRedirects = false;

      final response = await request.close().timeout(timeout);
      if (response.statusCode != 200) return false;

      final body = await response
          .transform(utf8.decoder)
          .join()
          .timeout(timeout);

      final data = jsonDecode(body);
      if (data is! Map<String, dynamic>) return false;

      return appleUpdateAvailable(data, info.version);
    } finally {
      client.close(force: true);
    }
  }

  static Future<bool> openStore() async {
    if (kIsWeb) return false;

    try {
      final Uri uri;

      if (defaultTargetPlatform == TargetPlatform.android) {
        uri = Uri.https("play.google.com", "/store/apps/details", {
          "id": packageId,
        });
      } else if (defaultTargetPlatform == TargetPlatform.iOS) {
        uri = Uri.https("apps.apple.com", "/app/id$appStoreId");
      } else {
        return false;
      }

      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }
}
