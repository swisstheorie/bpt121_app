import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:shared_preferences/shared_preferences.dart";
import "package:bpt121_app/widgets/update_announcement_card.dart";
import "package:bpt121_app/services/update_announcement.dart";

void main() {
  for (final lang in ["de", "fr", "it"]) {
    for (final premium in [false, true]) {
      testWidgets("Announcement $lang premium=$premium", (tester) async {
        SharedPreferences.setMockInitialValues({});

        Widget app() => MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: UpdateAnnouncementCard(language: lang, premium: premium),
            ),
          ),
        );

        await tester.pumpWidget(app());
        await tester.pumpAndSettle();

        expect(find.text(UpdateAnnouncement.title(lang)), findsOneWidget);

        expect(
          find.text(UpdateAnnouncement.accessMessage(lang, premium)),
          findsOneWidget,
        );

        await tester.tap(find.byKey(const ValueKey("dismiss_update_2027")));
        await tester.pumpAndSettle();

        expect(find.text(UpdateAnnouncement.title(lang)), findsNothing);

        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpWidget(app());
        await tester.pumpAndSettle();

        expect(find.text(UpdateAnnouncement.title(lang)), findsNothing);
        expect(await UpdateAnnouncement.shouldShow(), isFalse);
      });
    }
  }
}
