class PremiumCampaign {
  const PremiumCampaign._();

  static const int catalogYear = 2027;

  static bool isYearEndOffer(DateTime now) {
    return now.isBefore(DateTime(2027, 1, 1));
  }

  static String title(String language, DateTime now) {
    final yearEnd = isYearEndOffer(now);
    switch (language) {
      case "fr":
        return yearEnd ? "Offre de fin d’année 2026" : "Offre avantageuse 2027";
      case "it":
        return yearEnd
            ? "Offerta di fine anno 2026"
            : "Offerta vantaggiosa 2027";
      default:
        return yearEnd ? "Jahresendangebot 2026" : "Vorteilsangebot 2027";
    }
  }

  static String subtitle(String language) {
    switch (language) {
      case "fr":
        return "Préparation à l’examen 2027";
      case "it":
        return "Preparazione all’esame 2027";
      default:
        return "Prüfungsvorbereitung 2027";
    }
  }
}
