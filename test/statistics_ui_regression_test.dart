import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:shared_preferences/shared_preferences.dart";
import "package:bpt121_app/main.dart";
import "package:bpt121_app/services/app_update_service.dart";

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    AppUpdateService.testCheckOverride = () async => false;
  });

  tearDown(() {
    AppUpdateService.testCheckOverride = null;
  });

  testWidgets("Real home statistics show actual mastered questions", (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(440, 956);

    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    SharedPreferences.setMockInitialValues({
      "selected_language": "de",
      "bpt121_correct_question_ids": "[1,2,3,4,5,6,7,8]",
      "bpt121_wrong_question_ids": "[9,10]",
      "bpt121_seen_question_ids": "[1,2,3,4,5,6,7,8,9,10]",
      "bpt121_whats_new_2027_seen": true,
    });

    await tester.pumpWidget(Bpt121App(initialLanguage: "de"));

    await tester.pumpAndSettle();

    final disclaimer = find.text("Verstanden & Fortfahren");

    if (disclaimer.evaluate().isNotEmpty) {
      await tester.ensureVisible(disclaimer);
      await tester.tap(disclaimer);
      await tester.pumpAndSettle();
    }

    expect(find.text("8/500"), findsOneWidget);
    expect(find.text("498/500"), findsNothing);
  });
}
