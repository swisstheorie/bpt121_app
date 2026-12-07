import "package:flutter_test/flutter_test.dart";
import "package:bpt121_app/premium_campaign.dart";

void main() {
  final before = DateTime(2026, 12, 31, 23, 59, 59);
  final after = DateTime(2027, 1, 1);

  test("Campaign switches at midnight", () {
    expect(PremiumCampaign.isYearEndOffer(before), isTrue);
    expect(PremiumCampaign.isYearEndOffer(after), isFalse);
  });

  test("German campaign", () {
    expect(PremiumCampaign.title("de", before), "Jahresendangebot 2026");
    expect(PremiumCampaign.title("de", after), "Vorteilsangebot 2027");
  });

  test("French campaign", () {
    expect(PremiumCampaign.title("fr", before), "Offre de fin d’année 2026");
    expect(PremiumCampaign.title("fr", after), "Offre avantageuse 2027");
  });

  test("Italian campaign", () {
    expect(PremiumCampaign.title("it", before), "Offerta di fine anno 2026");
    expect(PremiumCampaign.title("it", after), "Offerta vantaggiosa 2027");
  });

  test("Catalog year remains 2027", () {
    expect(PremiumCampaign.catalogYear, 2027);
    expect(PremiumCampaign.subtitle("de"), contains("2027"));
    expect(PremiumCampaign.subtitle("fr"), contains("2027"));
    expect(PremiumCampaign.subtitle("it"), contains("2027"));
  });
}
