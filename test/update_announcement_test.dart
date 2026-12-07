import "package:flutter_test/flutter_test.dart";
import "package:shared_preferences/shared_preferences.dart";
import "package:bpt121_app/services/update_announcement.dart";

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test("Announcement is initially visible", () async {
    SharedPreferences.setMockInitialValues({});
    expect(await UpdateAnnouncement.shouldShow(), isTrue);
  });

  test("Dismissed announcement stays dismissed", () async {
    SharedPreferences.setMockInitialValues({});
    await UpdateAnnouncement.markSeen();
    expect(await UpdateAnnouncement.shouldShow(), isFalse);
  });

  test("All languages contain updated features", () {
    for (final lang in ["de", "fr", "it"]) {
      expect(UpdateAnnouncement.title(lang), contains("2027"));
      expect(UpdateAnnouncement.features(lang), hasLength(4));
      expect(UpdateAnnouncement.features(lang).first, contains("500"));
      expect(UpdateAnnouncement.continueLabel(lang), isNotEmpty);
    }
  });

  test("Premium and free customers receive distinct messages", () {
    for (final lang in ["de", "fr", "it"]) {
      expect(
        UpdateAnnouncement.accessMessage(lang, true),
        isNot(UpdateAnnouncement.accessMessage(lang, false)),
      );
      expect(UpdateAnnouncement.accessMessage(lang, false), contains("30"));
      expect(UpdateAnnouncement.accessMessage(lang, false), contains("500"));
    }
  });

  test("Dismissing preserves language and unrelated preferences", () async {
    SharedPreferences.setMockInitialValues({
      "bpt121_selected_language": "it",
      "bpt121_disclaimer_seen": true,
    });
    await UpdateAnnouncement.markSeen();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString("bpt121_selected_language"), "it");
    expect(prefs.getBool("bpt121_disclaimer_seen"), isTrue);
  });
}
