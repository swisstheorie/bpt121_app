import "package:shared_preferences/shared_preferences.dart";

class UpdateAnnouncement {
  const UpdateAnnouncement._();

  static const seenKey = "bpt121_whats_new_2027_seen";

  static Future<bool> shouldShow() async {
    final prefs = await SharedPreferences.getInstance();
    return !(prefs.getBool(seenKey) ?? false);
  }

  static Future<void> markSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(seenKey, true);
  }

  static String title(String language) {
    switch (language) {
      case "fr":
        return "Bienvenue dans la mise à jour 2027 !";
      case "it":
        return "Benvenuto nell’aggiornamento 2027!";
      default:
        return "Willkommen im Update 2027!";
    }
  }

  static List<String> features(String language) {
    switch (language) {
      case "fr":
        return [
          "500 questions révisées",
          "Trois langues : DE, FR, IT",
          "Six thèmes de préparation",
          "Nouveau design 2027",
        ];
      case "it":
        return [
          "500 domande revisionate",
          "Tre lingue: DE, FR, IT",
          "Sei categorie di preparazione",
          "Nuovo design 2027",
        ];
      default:
        return [
          "500 überarbeitete Übungsfragen",
          "Drei Sprachen: DE, FR, IT",
          "Sechs Themenbereiche",
          "Neues Design 2027",
        ];
    }
  }

  static String accessMessage(String language, bool premium) {
    switch (language) {
      case "fr":
        return premium
            ? "Votre version complète reste active, sans frais supplémentaires."
            : "30 questions gratuites. La version complète donne accès aux 500 questions.";
      case "it":
        return premium
            ? "La tua versione completa resta attiva, senza costi aggiuntivi."
            : "30 domande gratuite. La versione completa include tutte le 500 domande.";
      default:
        return premium
            ? "Ihre Vollversion bleibt aktiv. Keine zusätzlichen Kosten."
            : "30 kostenlose Fragen. Die Vollversion enthält alle 500 Fragen.";
    }
  }

  static String continueLabel(String language) {
    switch (language) {
      case "fr":
        return "Continuer à apprendre";
      case "it":
        return "Continua a studiare";
      default:
        return "Weiterlernen";
    }
  }
}
