import "package:flutter_test/flutter_test.dart";
import "package:bpt121_app/services/app_update_service.dart";

void main() {
  test("Newer version is detected", () {
    expect(AppUpdateService.isNewer("1.0.5", "1.0.4"), isTrue);
  });

  test("Same version is ignored", () {
    expect(AppUpdateService.isNewer("1.0.5", "1.0.5"), isFalse);
  });

  test("Older version is ignored", () {
    expect(AppUpdateService.isNewer("1.0.4", "1.0.5"), isFalse);
  });

  test("Numeric version comparison", () {
    expect(AppUpdateService.isNewer("1.0.10", "1.0.9"), isTrue);
    expect(AppUpdateService.isNewer("2.0.0", "1.9.9"), isTrue);
  });

  test("Equivalent version components", () {
    expect(AppUpdateService.isNewer("1.2", "1.2.0"), isFalse);
  });

  test("Invalid versions fail safely", () {
    expect(AppUpdateService.isNewer("", "1.0.4"), isFalse);
    expect(AppUpdateService.isNewer("invalid", "1.0.4"), isFalse);
  });

  test("Empty Apple result is ignored", () {
    expect(
      AppUpdateService.appleUpdateAvailable({"results": []}, "1.0.4"),
      isFalse,
    );
  });

  test("Verified Apple identity and newer version", () {
    expect(
      AppUpdateService.appleUpdateAvailable({
        "results": [
          {
            "trackId": 6824474238,
            "bundleId": "ch.swisstheorie.bpt121",
            "version": "1.0.5",
          },
        ],
      }, "1.0.4"),
      isTrue,
    );
  });

  test("Wrong Apple identity is rejected", () {
    expect(
      AppUpdateService.appleUpdateAvailable({
        "results": [
          {"trackId": 123, "bundleId": "other.app", "version": "9.0.0"},
        ],
      }, "1.0.4"),
      isFalse,
    );
  });
}
