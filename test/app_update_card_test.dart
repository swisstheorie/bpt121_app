import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:bpt121_app/widgets/app_update_card.dart";

void main() {
  for (final language in ["de", "fr", "it"]) {
    testWidgets("Available update in $language", (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppUpdateCard(language: language, check: () async => true),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byKey(const Key("app_update_available")), findsOneWidget);

      await tester.tap(find.byKey(const Key("dismiss_store_update")));

      await tester.pumpAndSettle();

      expect(find.byKey(const Key("app_update_available")), findsNothing);
    });
  }

  testWidgets("No update remains hidden", (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppUpdateCard(language: "de", check: () async => false),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byKey(const Key("app_update_available")), findsNothing);
  });

  testWidgets("Network failure remains non-blocking", (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppUpdateCard(
            language: "de",
            check: () async => throw Exception("Offline"),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key("app_update_available")), findsNothing);
  });

  testWidgets("Update button opens store", (tester) async {
    var calls = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppUpdateCard(
            language: "de",
            check: () async => true,
            openStore: () async {
              calls++;
              return true;
            },
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key("open_update_store")));
    await tester.pumpAndSettle();

    expect(calls, 1);
  });
}
