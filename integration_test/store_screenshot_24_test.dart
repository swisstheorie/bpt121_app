import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:google_fonts/google_fonts.dart";
import "package:integration_test/integration_test.dart";
import "package:shared_preferences/shared_preferences.dart";
import "package:bpt121_app/main.dart";
import "package:bpt121_app/screens/exam_screen.dart";
import "package:bpt121_app/models/exam_result.dart";
import "package:bpt121_app/ui_translations.dart";
import "package:bpt121_app/services/storage_service.dart";
import "package:bpt121_app/services/app_update_service.dart";

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  const language = String.fromEnvironment(
    "SCREENSHOT_LANGUAGE",
    defaultValue: "de",
  );

  testWidgets("Localized store screenshot navigation", (tester) async {
    expect(["de", "fr", "it"], contains(language));

    final ui = UiTranslations.of(language);

    GoogleFonts.config.allowRuntimeFetching = false;

    SharedPreferences.setMockInitialValues({
      "bpt121_whats_new_2027_seen": true,
    });

    AppUpdateService.testCheckOverride = () async => false;

    addTearDown(() {
      AppUpdateService.testCheckOverride = null;
    });

    await StorageService.saveSelectedLanguage(language);
    await StorageService.markExamDisclaimerSeen();
    await StorageService.setThemeMode("light");
    await StorageService.setPremium(false);

    await StorageService.recordQuestionAnswers({
      1: true,
      2: true,
      3: false,
      4: true,
      5: false,
      6: true,
      7: true,
      8: true,
      9: true,
      10: true,
    });

    await StorageService.setFavorite(2, true);
    await StorageService.setFavorite(4, true);
    await StorageService.setFavorite(9, true);

    await StorageService.saveExamResult(
      ExamResult(
        id: "screenshot_demo_exam",
        date: DateTime(2026, 12, 7),
        language: language,
        totalQuestions: 30,
        correctCount: 28,
        incorrectCount: 2,
        percentage: 93,
        isPassed: true,
      ),
    );

    await tester.pumpWidget(Bpt121App(initialLanguage: language));

    Future<void> settle() async {
      await tester.pumpAndSettle(const Duration(milliseconds: 100));
      expect(tester.takeException(), isNull);
    }

    Future<void> capture(String name) async {
      await settle();
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);
      await binding.takeScreenshot("${language}_$name");
    }

    Future<void> navigate(String label) async {
      final target = find.descendant(
        of: find.byType(BottomNavigationBar),
        matching: find.text(label),
      );

      expect(target, findsOneWidget);
      await tester.tap(target);
      await settle();
    }

    await settle();

    final bar = tester.widget<BottomNavigationBar>(
      find.byType(BottomNavigationBar),
    );

    expect(bar.items.map((item) => item.label).toList(), [
      ui.navHome,
      ui.navLearn,
      ui.navStats,
      ui.navProfile,
    ]);

    await capture("01_home");

    await navigate(ui.navLearn);
    expect(find.text(ui.learnTitle), findsOneWidget);
    await capture("02_learning");

    final navContext = tester.element(find.byType(BottomNavigationBar));

    final navigator = Navigator.of(navContext);

    navigator.push<void>(
      MaterialPageRoute<void>(
        builder: (_) => ExamScreen(language: language, mode: ExamMode.standard),
      ),
    );

    await settle();
    expect(find.byType(ExamScreen), findsOneWidget);
    await capture("03_questions");

    navigator.pop();
    await settle();

    await navigate(ui.navProfile);

    expect(find.text(ui.profileTitle), findsOneWidget);

    final premium = find.text(ui.unlockFullTitle);

    expect(premium, findsWidgets);

    await tester.ensureVisible(premium.first);
    await settle();

    expect(premium.first.hitTestable(), findsOneWidget);

    await capture("04_premium");
  });
}
