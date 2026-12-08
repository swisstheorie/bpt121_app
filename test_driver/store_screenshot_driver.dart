import "dart:io";

import "package:integration_test/integration_test_driver_extended.dart";

Future<void> main() async {
  final output = Platform.environment["SCREENSHOT_OUTPUT_DIR"];

  if (output == null || output.isEmpty) {
    throw StateError("SCREENSHOT_OUTPUT_DIR missing");
  }

  await Directory(output).create(recursive: true);

  await integrationDriver(
    onScreenshot: (name, bytes, [args]) async {
      if (bytes.isEmpty) {
        return false;
      }

      final file = File("$output/$name.png");
      await file.writeAsBytes(bytes, flush: true);
      return true;
    },
  );
}
