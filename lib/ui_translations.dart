import 'premium_campaign.dart';

class UiTranslations {
  final String navHome;
  final String navLearn;
  final String navStats;
  final String navProfile;

  // Home
  final String standHeader;
  final String welcomeTitle;
  final String freemiumPill;
  final String freemiumTitle;
  final String freemiumSub;
  final String freemiumBtn;
  final String simulationTag;
  final String officialExam;
  final String readyForStart;
  final String readyPercent;
  final String mastered;
  final String quote;
  final String lastTest;
  final String progressTitle;
  final String targetThreshold;
  final String paramQuestions;
  final String paramMinutes;
  final String paramMistakes;
  final String officialSimulationSub;
  final String passed;
  final String failed;

  // Learn
  final String learnTitle;
  final String sixTopics;
  final String learnSub;
  final String learnBannerTitle;
  final String learnBannerSub;
  final String unlockBtn;
  final String targetedTraining;
  final String wrongQuestions;
  final String favorites;
  final String zeroMistakes;
  final String countMistakes;
  final String countFavorites;
  final String noQuestions;
  final String perfectPrepared;
  final String repeatNow;
  final String topicTraining;
  final String topicsCountLabel;
  final String seenLabel;
  final String freeBadgeLabel;
  final String correctBadge;
  final String wrongBadge;
  final String practiceMistakes;

  // Stats
  final String statsTitle;
  final String noExamsTitle;
  final String noExamsSub;
  final String statExams;
  final String statPassed;
  final String statSuccessRate;
  final String examHistory;

  // Profile
  final String profileTitle;
  final String candidateTitle;
  final String candidateSubtitle;
  final String proVersion;
  final String freeVersion;
  final String unlockFullTitle;
  final String unlockFullSub;
  final String unlockFullBtn;
  final String learningStatusSection;
  final String noMistakesRecorded;
  final String noFavoritesMarked;
  final String practiceBtn;
  final String appearanceSection;
  final String themeLight;
  final String themeDark;
  final String themeSystem;
  final String examLanguageSection;
  final String legalSection;
  final String restorePurchases;
  final String storeKitSub;
  final String privacyPolicy;
  final String privacySub;
  final String termsOfUse;
  final String termsSub;
  final String officialDisclaimer;
  final String disclaimerSub;
  final String officialRegulation;
  final String regulationSub;
  final String dataStorage;
  final String dataStorageSub;
  final String appVersion;
  final String resetProgress;

  // Paywall Modal
  final String paywallPriceSub;
  final String paywallFeature1Title;
  final String paywallFeature1Sub;
  final String paywallFeature2Title;
  final String paywallFeature2Sub;
  final String paywallFeature3Title;
  final String paywallFeature3Sub;
  final String paywallLater;

  // Exam / Quiz Navigation & Dialogs
  final String examScreenTitle;
  final String questionWord;
  final String ofWord;
  final String btnBack;
  final String btnNext;
  final String exitDialogTitle;
  final String exitDialogMessage;
  final String btnContinueExam;
  final String btnFinishExam;
  final String submitDialogTitle;
  final String answeredQuestions;
  final String openQuestions;
  final String unansweredWarning;
  final String btnSubmitNow;

  // Disclaimer Modal
  final String disclaimerModalTitle;
  final String disclaimerBadge;
  final String disclaimerP1;
  final String disclaimerNoticeHeader;
  final String disclaimerP2;
  final String disclaimerP3;
  final String btnUnderstandContinue;

  // Result / Auswertung Screen
  final String resultPassSub;
  final String resultFailSub;
  final String statOpen;
  final String guaranteeTitle;
  final String guaranteeSub;
  final String guaranteeBtn;
  final String btnReviewAnswers;
  final String btnRepeatExam;
  final String btnBackToMenu;

  // Dynamic plural helper fields
  final String practiceOneMistake;
  final String practiceMultipleMistakes;

  const UiTranslations({
    required this.navHome,
    required this.navLearn,
    required this.navStats,
    required this.navProfile,
    required this.standHeader,
    required this.welcomeTitle,
    required this.freemiumPill,
    required this.freemiumTitle,
    required this.freemiumSub,
    required this.freemiumBtn,
    required this.simulationTag,
    required this.officialExam,
    required this.readyForStart,
    required this.readyPercent,
    required this.mastered,
    required this.quote,
    required this.lastTest,
    required this.progressTitle,
    required this.targetThreshold,
    required this.paramQuestions,
    required this.paramMinutes,
    required this.paramMistakes,
    required this.officialSimulationSub,
    required this.passed,
    required this.failed,
    required this.learnTitle,
    required this.sixTopics,
    required this.learnSub,
    required this.learnBannerTitle,
    required this.learnBannerSub,
    required this.unlockBtn,
    required this.targetedTraining,
    required this.wrongQuestions,
    required this.favorites,
    required this.zeroMistakes,
    required this.countMistakes,
    required this.countFavorites,
    required this.noQuestions,
    required this.perfectPrepared,
    required this.repeatNow,
    required this.topicTraining,
    required this.topicsCountLabel,
    required this.seenLabel,
    required this.freeBadgeLabel,
    required this.correctBadge,
    required this.wrongBadge,
    required this.practiceMistakes,
    required this.statsTitle,
    required this.noExamsTitle,
    required this.noExamsSub,
    required this.statExams,
    required this.statPassed,
    required this.statSuccessRate,
    required this.examHistory,
    required this.profileTitle,
    required this.candidateTitle,
    required this.candidateSubtitle,
    required this.proVersion,
    required this.freeVersion,
    required this.unlockFullTitle,
    required this.unlockFullSub,
    required this.unlockFullBtn,
    required this.learningStatusSection,
    required this.noMistakesRecorded,
    required this.noFavoritesMarked,
    required this.practiceBtn,
    required this.appearanceSection,
    required this.themeLight,
    required this.themeDark,
    required this.themeSystem,
    required this.examLanguageSection,
    required this.legalSection,
    required this.restorePurchases,
    required this.storeKitSub,
    required this.privacyPolicy,
    required this.privacySub,
    required this.termsOfUse,
    required this.termsSub,
    required this.officialDisclaimer,
    required this.disclaimerSub,
    required this.officialRegulation,
    required this.regulationSub,
    required this.dataStorage,
    required this.dataStorageSub,
    required this.appVersion,
    required this.resetProgress,
    required this.paywallPriceSub,
    required this.paywallFeature1Title,
    required this.paywallFeature1Sub,
    required this.paywallFeature2Title,
    required this.paywallFeature2Sub,
    required this.paywallFeature3Title,
    required this.paywallFeature3Sub,
    required this.paywallLater,
    required this.examScreenTitle,
    required this.questionWord,
    required this.ofWord,
    required this.btnBack,
    required this.btnNext,
    required this.exitDialogTitle,
    required this.exitDialogMessage,
    required this.btnContinueExam,
    required this.btnFinishExam,
    required this.submitDialogTitle,
    required this.answeredQuestions,
    required this.openQuestions,
    required this.unansweredWarning,
    required this.btnSubmitNow,
    required this.disclaimerModalTitle,
    required this.disclaimerBadge,
    required this.disclaimerP1,
    required this.disclaimerNoticeHeader,
    required this.disclaimerP2,
    required this.disclaimerP3,
    required this.btnUnderstandContinue,
    required this.resultPassSub,
    required this.resultFailSub,
    required this.statOpen,
    required this.guaranteeTitle,
    required this.guaranteeSub,
    required this.guaranteeBtn,
    required this.btnReviewAnswers,
    required this.btnRepeatExam,
    required this.btnBackToMenu,
    required this.practiceOneMistake,
    required this.practiceMultipleMistakes,
  });

  String practiceMistakesLabel(int count) {
    if (count == 1) {
      return '1 $practiceOneMistake';
    }
    return '$count $practiceMultipleMistakes';
  }

  static const UiTranslations de = UiTranslations(
    navHome: 'Home',
    navLearn: 'Lernen',
    navStats: 'Statistik',
    navProfile: 'Profil',
    standHeader: 'STAND: 2027 · NEUE PRÜFUNGSFRAGEN',
    welcomeTitle: 'Dein Weg zur Prüfungsreife',
    freemiumPill: '2027 · NEU: BPT 121 Fragenkatalog',
    freemiumTitle: 'Aktueller Fragenkatalog 2027: 30 / 500 Fragen verfügbar',
    freemiumSub: 'Bereiten Sie sich mit dem Fragenkatalog 2027 auf die BPT 121 Prüfung vor. Schalten Sie alle 500 Übungsfragen für nur CHF 15.00 frei.',
    freemiumBtn: 'Alle 500 Fragen freischalten (CHF 15.00) 🔓',
    simulationTag: 'SIMULATION',
    officialExam: 'Offizielle Prüfung',
    readyForStart: 'BEREIT FÜR START',
    readyPercent: 'BEREIT',
    mastered: 'GEMEISTERT',
    quote: 'QUOTE',
    lastTest: 'LETZTER TEST',
    progressTitle: 'Ausbildungsfortschritt',
    targetThreshold: 'Ziel: 90% Schwellenwert',
    paramQuestions: '30 Fragen',
    paramMinutes: '45 Minuten',
    paramMistakes: 'Max. 3 Fehler',
    officialSimulationSub: 'Offizielle Simulation (30 Fragen · 45 Min)',
    passed: 'Bestanden',
    failed: 'Nicht bestanden',
    learnTitle: 'Lernbereich',
    sixTopics: '6 THEMENGEBIETE',
    learnSub: 'Vertiefen Sie Ihr Wissen systematisch nach offiziellen Schweizer ARV 2 Richtlinien.',
    learnBannerTitle: '30 / 500 Fragen freigeschaltet 🔒',
    learnBannerSub: 'Kostenlose Testversion mit Schweizer Quoten.',
    unlockBtn: 'Freischalten',
    targetedTraining: 'Gezieltes Training',
    wrongQuestions: 'Falsche Fragen',
    favorites: 'Favoriten',
    zeroMistakes: '0 Fehler ✨',
    countMistakes: 'Fehler',
    countFavorites: 'gemerkt',
    noQuestions: 'Keine Fragen',
    perfectPrepared: 'Perfekt vorbereitet!',
    repeatNow: 'Jetzt wiederholen',
    topicTraining: 'Thementraining',
    topicsCountLabel: 'Themengebiete',
    seenLabel: 'gesehen',
    freeBadgeLabel: 'frei',
    correctBadge: 'Richtig',
    wrongBadge: 'Falsch',
    practiceMistakes: 'Fehler üben',
    statsTitle: 'Lernstatistik',
    noExamsTitle: 'Noch keine Prüfungen absolviert',
    noExamsSub: 'Sobald Sie eine Probeprüfung abschliessen, werden Ihre Ergebnisse und Ihre Erfolgsquote hier angezeigt.',
    statExams: 'Prüfungen',
    statPassed: 'Bestanden',
    statSuccessRate: 'Erfolgsquote',
    examHistory: 'Prüfungshistorie',
    profileTitle: 'Profil & Einstellungen',
    candidateTitle: 'BPT 121 Kandidat',
    candidateSubtitle: 'Schweizer Taxiprüfung (ARV 2)',
    proVersion: 'PRO / Vollversion ✨',
    freeVersion: 'Kostenlos',
    unlockFullTitle: 'BPT 121 Vollversion freischalten 🔓',
    unlockFullSub: '500 aktuelle Fragen (2027) · CHF 15.00 (Einmalig)',
    unlockFullBtn: 'Jetzt freischalten (CHF 15.00)',
    learningStatusSection: 'Lernstand & Wiederholung',
    noMistakesRecorded: 'Keine Fehler erfasst',
    noFavoritesMarked: 'Keine Fragen markiert',
    practiceBtn: 'Üben',
    appearanceSection: 'Erscheinungsbild',
    themeLight: 'Hell',
    themeDark: 'Dunkel',
    themeSystem: 'System',
    examLanguageSection: 'Prüfungssprache',
    legalSection: 'Rechtliche Grundlagen & Info',
    restorePurchases: 'Käufe wiederherstellen',
    storeKitSub: 'StoreKit / Google Play',
    privacyPolicy: 'Datenschutzerklärung',
    privacySub: "Lokale Speicherung & Datenschutz",
    termsOfUse: 'Nutzungsbedingungen (AGB)',
    termsSub: 'AGB & Richtlinien',
    officialDisclaimer: 'Offizieller Prüfungshinweis',
    disclaimerSub: 'ASA-Richtlinien',
    officialRegulation: 'Offizielle Verordnung (ARV 2)',
    regulationSub: 'ARV 2 (SR 822.222)',
    dataStorage: 'Datenspeicherung',
    dataStorageSub: 'Lokal auf diesem Gerät',
    appVersion: 'App-Version',
    resetProgress: 'Lernstand zurücksetzen',
    paywallPriceSub: 'CHF 15.00 (Einmalig · Lebenslanger Zugriff)',
    paywallFeature1Title: 'Alle 500 ARV 2 Prüfungsfragen',
    paywallFeature1Sub:
        'Alle 500 Übungsfragen des BPT 121 Fragenkatalogs 2027.',
    paywallFeature2Title: 'Dynamische Prüfungssimulation',
    paywallFeature2Sub:
        'Unbegrenzte Zufallsprüfungen mit realem 45–Minuten-Timer.',
    paywallFeature3Title: '100% Offline & Werbefrei',
    paywallFeature3Sub:
        'Einmaliger Kauf – kein Abo, keine Registrierung, keine Werbung.',
    paywallLater: 'Später',
    examScreenTitle: 'BPT 121 Vollprüfung',
    questionWord: 'Frage',
    ofWord: 'von',
    btnBack: 'Zurück',
    btnNext: 'Nächste Frage',
    exitDialogTitle: 'Prüfung abbrechen?',
    exitDialogMessage: 'Möchten Sie die laufende Prüfung wirklich verlassen? Bisher beantwortete Fragen werden in Ihrem Lernfortschritt gespeichert.',
    btnContinueExam: 'Weiter prüfen',
    btnFinishExam: 'Prüfung beenden',
    submitDialogTitle: 'Prüfung abgeben?',
    answeredQuestions: 'Beantwortete Fragen',
    openQuestions: 'Offene Fragen',
    unansweredWarning: 'Wichtig: Unbeantwortete Fragen erhalten 0 Punkte und gelten als falsch.',
    btnSubmitNow: 'Jetzt abgeben',
    disclaimerModalTitle: 'Offizieller Prüfungshinweis (BPT 121)',
    disclaimerBadge: 'ASA / ARV 2 RICHTLINIEN',
    disclaimerP1: 'Die Schweizer Theorieprüfung BPT 121 (ARV 2) wird an den kantonalen Strassenverkehrsämtern digital am PC absolviert.',
    disclaimerNoticeHeader: 'Hinweis zur Fragenauthentizität:',
    disclaimerP2: 'Die Vereinigung der Strassenverkehrsämter (asa) sowie die kantonalen Behörden veröffentlichen die amtlichen Original-Prüfungsfragen grundsätzlich nicht.',
    disclaimerP3: 'Unser Fragenkatalog (500 Fragen) wurde präzise auf Basis der gesetzlichen Verordnung (ARV 2, SR 822.222) und der offiziellen asa-Prüfungsrichtlinien verfasst. Er deckt alle prüfungsrelevanten Themenbereiche und Fragetypen vollständig und realitätsgetreu ab.',
    btnUnderstandContinue: 'Verstanden & Fortfahren',
    resultPassSub:
        'Herzlichen Glückwunsch! Sie haben die Bestehensgrenze erreicht.',
    resultFailSub: 'Für das offizielle Bestehen sind mindestens 27 von 30 richtigen Antworten (%90) erforderlich (maximal 3 Fehler).',
    statOpen: 'Offen',
    guaranteeTitle: 'Gezielt auf die Prüfung vorbereiten',
    guaranteeSub:
        'Alle 500 Übungsfragen (2027) nach Schweizer ARV 2 freischalten.',
    guaranteeBtn: 'Alle 500 Prüfungsfragen (2027) freischalten 🔓 (CHF 15.00)',
    btnReviewAnswers: 'Antworten & Erklärungen prüfen',
    btnRepeatExam: 'Prüfung wiederholen',
    btnBackToMenu: 'Zurück zum Hauptmenü',
    practiceOneMistake: 'falsche Frage üben',
    practiceMultipleMistakes: 'falsche Fragen üben',
  );

  static const UiTranslations fr = UiTranslations(
    navHome: 'Accueil',
    navLearn: 'Apprendre',
    navStats: 'Statistiques',
    navProfile: 'Profil',
    standHeader: 'ÉTAT : 2027 · NOUVELLES QUESTIONS D\'EXAMEN',
    welcomeTitle: 'Votre chemin vers la réussite à l\'examen',
    freemiumPill: '2027 · NOUVEAU : Catalogue BPT 121',
    freemiumTitle:
        'Catalogue de questions 2027 : 30 / 500 questions disponibles',
    freemiumSub: 'Préparez votre examen BPT 121 avec le catalogue 2027. Débloquez les 500 questions d’entraînement pour seulement CHF 15.00.',
    freemiumBtn: 'Débloquer les 500 questions (CHF 15.00) 🔓',
    simulationTag: 'SIMULATION',
    officialExam: 'Examen officiel',
    readyForStart: 'PRÊT AU DÉPART',
    readyPercent: 'PRÊT',
    mastered: 'MAÎTRISÉ',
    quote: 'TAUX',
    lastTest: 'DERNIER TEST',
    progressTitle: 'Progression de la formation',
    targetThreshold: 'Objectif : seuil de 90%',
    paramQuestions: '30 Questions',
    paramMinutes: '45 Minutes',
    paramMistakes: 'Max. 3 Fautes',
    officialSimulationSub: 'Simulation officielle (30 questions · 45 min)',
    passed: 'Réussi',
    failed: 'Échoué',
    learnTitle: 'Zone d\'apprentissage',
    sixTopics: '6 DOMAINES',
    learnSub: 'Approfondissez vos connaissances selon les directives officielles suisses de l\'OTR 2.',
    learnBannerTitle: '30 / 500 questions débloquées 🔒',
    learnBannerSub: 'Version d\'essai gratuite avec quotas suisses.',
    unlockBtn: 'Débloquer',
    targetedTraining: 'Entraînement ciblé',
    wrongQuestions: 'Questions incorrectes',
    favorites: 'Favoris',
    zeroMistakes: '0 Faute ✨',
    countMistakes: 'fautes',
    countFavorites: 'enregistrés',
    noQuestions: 'Aucune question',
    perfectPrepared: 'Parfaitement préparé !',
    repeatNow: 'Répéter maintenant',
    topicTraining: 'Entraînement par thème',
    topicsCountLabel: 'domaines',
    seenLabel: 'vus',
    freeBadgeLabel: 'gratuit',
    correctBadge: 'Correct',
    wrongBadge: 'Faux',
    practiceMistakes: 'Réviser les erreurs',
    statsTitle: 'Statistiques d\'apprentissage',
    noExamsTitle: 'Aucun examen passé pour le moment',
    noExamsSub: 'Dès que vous terminez un examen blanc, vos résultats et votre taux de réussite s\'afficheront ici.',
    statExams: 'Examens',
    statPassed: 'Réussis',
    statSuccessRate: 'Taux de réussite',
    examHistory: 'Historique des examens',
    profileTitle: 'Profil & Paramètres',
    candidateTitle: 'Candidat BPT 121',
    candidateSubtitle: 'Examen de taxi suisse (OTR 2)',
    proVersion: 'PRO / Version complète ✨',
    freeVersion: 'Gratuit',
    unlockFullTitle: 'Débloquer la version complète BPT 121 🔓',
    unlockFullSub: '500 questions actuelles (2027) · CHF 15.00 (Unique)',
    unlockFullBtn: 'Débloquer maintenant (CHF 15.00)',
    learningStatusSection: 'Progression & Répétition',
    noMistakesRecorded: 'Aucune erreur enregistrée',
    noFavoritesMarked: 'Aucune question enregistrée',
    practiceBtn: 'S\'exercer',
    appearanceSection: 'Apparence',
    themeLight: 'Clair',
    themeDark: 'Sombre',
    themeSystem: 'Système',
    examLanguageSection: 'Langue de l\'examen',
    legalSection: 'Bases légales & Infos',
    restorePurchases: 'Restaurer les achats',
    storeKitSub: 'StoreKit / Google Play',
    privacyPolicy: 'Protection des données',
    privacySub: "Stockage local et confidentialité",
    termsOfUse: 'Conditions d\'utilisation (CGU)',
    termsSub: 'CGU & Directives',
    officialDisclaimer: 'Avis officiel d\'examen',
    disclaimerSub: 'Directives ASA',
    officialRegulation: 'Ordonnance officielle (OTR 2)',
    regulationSub: 'OTR 2 (RS 822.222)',
    dataStorage: 'Stockage des données',
    dataStorageSub: 'Localement sur cet appareil',
    appVersion: 'Version de l\'application',
    resetProgress: 'Réinitialiser la progression',
    paywallPriceSub: 'CHF 15.00 (Unique · Accès à vie)',
    paywallFeature1Title: 'Toutes les 500 questions OTR 2',
    paywallFeature1Sub:
        'Les 500 questions de préparation du catalogue BPT 121 2027.',
    paywallFeature2Title: 'Simulation d\'examen dynamique',
    paywallFeature2Sub:
        'Examens aléatoires illimités avec un chronomètre réel de 45 minutes.',
    paywallFeature3Title: '100% Hors ligne et sans publicité',
    paywallFeature3Sub: 'Achat unique – pas d\'abonnement, pas d\'inscription, pas de publicité.',
    paywallLater: 'Plus tard',
    examScreenTitle: 'Examen complet BPT 121',
    questionWord: 'Question',
    ofWord: 'sur',
    btnBack: 'Précédent',
    btnNext: 'Question suivante',
    exitDialogTitle: 'Quitter l\'examen ?',
    exitDialogMessage: 'Voulez-vous vraiment quitter l\'examen en cours ? Les réponses données seront enregistrées dans votre progression.',
    btnContinueExam: 'Poursuivre l\'examen',
    btnFinishExam: 'Terminer l\'examen',
    submitDialogTitle: 'Rendre l\'examen ?',
    answeredQuestions: 'Questions répondues',
    openQuestions: 'Questions restantes',
    unansweredWarning: 'Important : Les questions sans réponse obtiennent 0 point et comptent comme fausses.',
    btnSubmitNow: 'Rendre maintenant',
    disclaimerModalTitle: 'Avis officiel d\'examen (BPT 121)',
    disclaimerBadge: 'DIRECTIVES ASA / OTR 2',
    disclaimerP1: 'L\'examen théorique suisse BPT 121 (OTR 2) se déroule sur ordinateur auprès des services cantonaux des automobiles.',
    disclaimerNoticeHeader: 'Remarque sur l\'authenticité des questions :',
    disclaimerP2: 'L\'association des services des automobiles (asa) et les autorités cantonales ne publient en principe pas les questions officielles d\'origine.',
    disclaimerP3: 'Notre catalogue de 500 questions a été rédigé avec précision sur la base de l\'ordonnance officielle (OTR 2, RS 822.222) et des directives de l\'asa. Il couvre l\'ensemble des thèmes et types de questions de manière réaliste.',
    btnUnderstandContinue: 'Compris et continuer',
    resultPassSub: 'Félicitations ! Vous avez atteint le seuil de réussite.',
    resultFailSub: 'Pour réussir l\'examen officiel, au moins 27 réponses correctes sur 30 (90%) sont requises (3 fautes au maximum).',
    statOpen: 'Restantes',
    guaranteeTitle: 'Se préparer efficacement à l’examen',
    guaranteeSub: 'Débloquez les 500 questions d’entraînement (2027) selon l\'OTR 2 suisse.',
    guaranteeBtn: 'Débloquer les 500 questions (2027) 🔓 (CHF 15.00)',
    btnReviewAnswers: 'Revoir les réponses & explications',
    btnRepeatExam: 'Recommencer l\'examen',
    btnBackToMenu: 'Retour au menu principal',
    practiceOneMistake: 'réviser l\'erreur',
    practiceMultipleMistakes: 'réviser les erreurs',
  );

  static const UiTranslations it = UiTranslations(
    navHome: 'Home',
    navLearn: 'Studio',
    navStats: 'Statistiche',
    navProfile: 'Profilo',
    standHeader: 'STATO: 2027 · NUOVE DOMANDE D\'ESAME',
    welcomeTitle: 'Il tuo percorso verso la preparazione all\'esame',
    freemiumPill: '2027 · NOVITÀ: Catalogo BPT 121',
    freemiumTitle: 'Catalogo domande 2027: 30 / 500 domande disponibili',
    freemiumSub: 'Preparati all’esame BPT 121 con il catalogo 2027. Sblocca tutte le 500 domande di esercitazione per soli CHF 15.00.',
    freemiumBtn: 'Sblocca tutte le 500 domande (CHF 15.00) 🔓',
    simulationTag: 'SIMULAZIONE',
    officialExam: 'Esame ufficiale',
    readyForStart: 'PRONTO AL VIA',
    readyPercent: 'PRONTO',
    mastered: 'SUPERATO',
    quote: 'QUOTA',
    lastTest: 'ULTIMO TEST',
    progressTitle: 'Avanzamento della formazione',
    targetThreshold: 'Obiettivo: soglia del 90%',
    paramQuestions: '30 Domande',
    paramMinutes: '45 Minuti',
    paramMistakes: 'Max. 3 Errori',
    officialSimulationSub: 'Simulazione ufficiale (30 domande · 45 min)',
    passed: 'Superato',
    failed: 'Non superato',
    learnTitle: 'Area di studio',
    sixTopics: '6 MATERIE',
    learnSub: 'Approfondisci le tue conoscenze secondo le direttive ufficiali svizzere OLR 2.',
    learnBannerTitle: '30 / 500 domande sbloccate 🔒',
    learnBannerSub: 'Versione di prova gratuita con quote svizzere.',
    unlockBtn: 'Sblocca',
    targetedTraining: 'Allenamento mirato',
    wrongQuestions: 'Domande errate',
    favorites: 'Preferiti',
    zeroMistakes: '0 Errori ✨',
    countMistakes: 'errori',
    countFavorites: 'salvati',
    noQuestions: 'Nessuna domanda',
    perfectPrepared: 'Perfettamente preparato!',
    repeatNow: 'Ripeti ora',
    topicTraining: 'Allenamento per argomento',
    topicsCountLabel: 'materie',
    seenLabel: 'visti',
    freeBadgeLabel: 'gratuito',
    correctBadge: 'Corretto',
    wrongBadge: 'Errato',
    practiceMistakes: 'Esercita errori',
    statsTitle: 'Statistiche di studio',
    noExamsTitle: 'Nessun esame svolto finora',
    noExamsSub: 'Non appena completerai una simulazione d\'esame, i tuoi risultati e la percentuale di successo appariranno qui.',
    statExams: 'Esami',
    statPassed: 'Superati',
    statSuccessRate: 'Percentuale di successo',
    examHistory: 'Cronologia esami',
    profileTitle: 'Profilo & Impostazioni',
    candidateTitle: 'Candidato BPT 121',
    candidateSubtitle: 'Esame di taxi svizzero (OLR 2)',
    proVersion: 'PRO / Versione completa ✨',
    freeVersion: 'Gratuito',
    unlockFullTitle: 'Sblocca la versione completa BPT 121 🔓',
    unlockFullSub: '500 domande attuali (2027) · CHF 15.00 (Una tantum)',
    unlockFullBtn: 'Sblocca ora (CHF 15.00)',
    learningStatusSection: 'Progresso & Ripasso',
    noMistakesRecorded: 'Nessun errore registrato',
    noFavoritesMarked: 'Nessuna domanda salvata',
    practiceBtn: 'Esercitati',
    appearanceSection: 'Aspetto',
    themeLight: 'Chiaro',
    themeDark: 'Scuro',
    themeSystem: 'Sistema',
    examLanguageSection: 'Lingua d\'esame',
    legalSection: 'Basi legali & Info',
    restorePurchases: 'Ripristina acquisti',
    storeKitSub: 'StoreKit / Google Play',
    privacyPolicy: 'Informativa sulla privacy',
    privacySub: "Memorizzazione locale e privacy",
    termsOfUse: 'Condizioni di utilizzo (CGU)',
    termsSub: 'Termini e direttive',
    officialDisclaimer: 'Avviso ufficiale d\'esame',
    disclaimerSub: 'Direttive ASA',
    officialRegulation: 'Ordinanza ufficiale (OLR 2)',
    regulationSub: 'OLR 2 (RS 822.222)',
    dataStorage: 'Memorizzazione dati',
    dataStorageSub: 'Localmente su questo dispositivo',
    appVersion: 'Versione dell\'app',
    resetProgress: 'Reimposta progresso',
    paywallPriceSub: 'CHF 15.00 (Una tantum · Accesso a vita)',
    paywallFeature1Title: 'Tutte le 500 domande OLR 2',
    paywallFeature1Sub:
        'Tutte le 500 domande di preparazione del catalogo BPT 121 2027.',
    paywallFeature2Title: 'Simulazione dinamica dell\'esame',
    paywallFeature2Sub:
        'Esami casuali illimitati con timer reale di 45 minuti.',
    paywallFeature3Title: '100% Offline e senza pubblicità',
    paywallFeature3Sub: 'Acquisto una tantum – nessun abbonamento, nessuna registrazione, nessuna pubblicità.',
    paywallLater: 'Più tardi',
    examScreenTitle: 'Esame completo BPT 121',
    questionWord: 'Domanda',
    ofWord: 'di',
    btnBack: 'Indietro',
    btnNext: 'Domanda successiva',
    exitDialogTitle: 'Interrompere l\'esame?',
    exitDialogMessage: 'Vuoi davvero uscire dall\'esame in corso? Le risposte date finora verranno salvate nei tuoi progressi.',
    btnContinueExam: 'Continua l\'esame',
    btnFinishExam: 'Termina l\'esame',
    submitDialogTitle: 'Consegnare l\'esame?',
    answeredQuestions: 'Domande risposte',
    openQuestions: 'Domande aperte',
    unansweredWarning: 'Importante: Le domande senza risposta ottengono 0 punti e contano come errate.',
    btnSubmitNow: 'Consegna ora',
    disclaimerModalTitle: 'Avviso ufficiale d\'esame (BPT 121)',
    disclaimerBadge: 'DIRETTIVE ASA / OLR 2',
    disclaimerP1: 'L\'esame teorico svizzero BPT 121 (OLR 2) si svolge al computer presso gli uffici cantonali della circolazione.',
    disclaimerNoticeHeader: 'Nota sull\'autenticità delle domande:',
    disclaimerP2: 'L\'associazione dei servizi della circolazione (asa) e le autorità cantonali non pubblicano le domande ufficiali originali.',
    disclaimerP3: 'Il nostro catalogo di 500 domande è stato redatto accuratamente in base all\'ordinanza ufficiale (OLR 2, RS 822.222) e alle direttive asa. Copre tutti gli argomenti e tipi di domande in modo realistico.',
    btnUnderstandContinue: 'Ho capito e continua',
    resultPassSub:
        'Congratulazioni! Hai raggiunto la soglia per superare l\'esame.',
    resultFailSub: 'Per superare l\'esame ufficiale sono necessarie almeno 27 risposte corrette su 30 (90%) (massimo 3 errori).',
    statOpen: 'Aperte',
    guaranteeTitle: 'Preparati efficacemente all’esame',
    guaranteeSub: 'Sblocca tutte le 500 domande di esercitazione (2027) secondo l\'OLR 2 svizzero.',
    guaranteeBtn: 'Sblocca tutte le 500 domande (2027) 🔓 (CHF 15.00)',
    btnReviewAnswers: 'Rivedi risposte & spiegazioni',
    btnRepeatExam: 'Ripeti l\'esame',
    btnBackToMenu: 'Torna al menu principal',
    practiceOneMistake: 'esercita errore',
    practiceMultipleMistakes: 'esercita errori',
  );

  static UiTranslations of(String code) {
    switch (code) {
      case 'fr':
        return fr;
      case 'it':
        return it;
      case 'de':
      default:
        return de;
    }
  }
}

extension PremiumCampaignUi on UiTranslations {
  String get campaignLanguage {
    if (identical(this, UiTranslations.fr)) return "fr";
    if (identical(this, UiTranslations.it)) return "it";
    return "de";
  }

  String get campaignTitle =>
      PremiumCampaign.title(campaignLanguage, DateTime.now());

  String get premiumActiveTitle {
    switch (campaignLanguage) {
      case "fr":
        return "Version complète active · 500 questions débloquées";
      case "it":
        return "Versione completa attiva · 500 domande sbloccate";
      default:
        return "Vollversion aktiv · Alle 500 Fragen freigeschaltet";
    }
  }

  String get premiumActiveSubtitle {
    switch (campaignLanguage) {
      case "fr":
        return "Accès à vie au catalogue BPT 121 2027.";
      case "it":
        return "Accesso a vita al catalogo BPT 121 2027.";
      default:
        return "Lebenslanger Zugriff auf den BPT 121 Fragenkatalog 2027.";
    }
  }
}

extension LocalizedPurchaseMessages on UiTranslations {
  String _purchaseText(String de, String fr, String it) {
    if (identical(this, UiTranslations.fr)) return fr;
    if (identical(this, UiTranslations.it)) return it;
    return de;
  }

  String get localizedPurchaseSuccess => _purchaseText(
    "✨ Vollversion erfolgreich freigeschaltet!",
    "✨ Version complète activée avec succès !",
    "✨ Versione completa attivata con successo!",
  );

  String get localizedRestoreSuccess => _purchaseText(
    "✨ Frühere Käufe erfolgreich wiederhergestellt!",
    "✨ Achats restaurés avec succès !",
    "✨ Acquisti ripristinati con successo!",
  );

  String get localizedRestoreEmpty => _purchaseText(
    "Keine früheren Käufe gefunden.",
    "Aucun achat antérieur trouvé.",
    "Nessun acquisto precedente trovato.",
  );

  String get localizedRestoreButton => _purchaseText(
    "Käufe wiederherstellen",
    "Restaurer les achats",
    "Ripristina acquisti",
  );

  String get localizedLater =>
      _purchaseText("Später", "Plus tard", "Più tardi");
}

extension LocalizedLegalTexts on UiTranslations {
  String get localizedPrivacyBody {
    if (identical(this, UiTranslations.fr)) {
      return "Vos progrès, résultats, favoris et listes d’erreurs sont enregistrés localement sur votre appareil.\n\nL’application ne contient aucune publicité et n’utilise aucun suivi publicitaire personnalisé.\n\nLes achats et leur restauration sont gérés par Apple App Store ou Google Play. Une connexion Internet peut être nécessaire.\n\nDes services techniques, notamment le chargement des polices, peuvent également utiliser Internet. Au démarrage, l’application peut contacter Apple ou Google Play pour vérifier la disponibilité d’une nouvelle version. Aucun progrès, résultat ou favori n’est transmis par cette vérification. Des données techniques telles que l’adresse IP peuvent être traitées lors de la connexion.\n\nMise à jour : 07.12.2026";
    }
    if (identical(this, UiTranslations.it)) {
      return "I progressi, i risultati, i preferiti e gli elenchi degli errori vengono salvati localmente sul dispositivo.\n\nL’app non contiene pubblicità e non utilizza il tracciamento pubblicitario personalizzato.\n\nGli acquisti e il loro ripristino sono gestiti tramite Apple App Store o Google Play. Potrebbe essere necessaria una connessione Internet.\n\nAnche servizi tecnici come il caricamento dei caratteri possono utilizzare Internet. All’avvio, l’app può contattare Apple o Google Play per verificare la disponibilità di una nuova versione. Durante questo controllo non vengono trasmessi progressi, risultati o preferiti. La connessione può comportare il trattamento di dati tecnici come l’indirizzo IP.\n\nAggiornamento: 07.12.2026";
    }
    return "Ihre Lernfortschritte, Prüfungsergebnisse, Favoriten und Fehlerlisten werden lokal auf Ihrem Gerät gespeichert.\n\nDie App enthält keine Werbung und verwendet kein personalisiertes Werbetracking.\n\nKäufe und deren Wiederherstellung werden über Apple App Store oder Google Play abgewickelt. Dafür kann eine Internetverbindung erforderlich sein.\n\nAuch technische Dienste wie das Laden von Schriftarten können eine Internetverbindung verwenden. Beim Start kann die App Apple oder Google Play kontaktieren, um die Verfügbarkeit einer neuen Version zu prüfen. Dabei werden keine Lernfortschritte, Prüfungsergebnisse oder Favoriten übertragen. Bei der Verbindung können technische Netzwerkdaten wie die IP-Adresse verarbeitet werden.\n\nStand: 07.12.2026";
  }

  String get localizedTermsBody {
    if (identical(this, UiTranslations.fr)) {
      return "BPT 121 Taxi Theorie est une application indépendante de préparation à l’examen théorique suisse BPT 121.\n\nLes 500 questions du catalogue 2027 sont des questions d’entraînement et non des questions officielles publiées par les autorités.\n\nL’application ne remplace ni l’examen officiel ni l’inscription auprès de l’autorité compétente. La réussite n’est pas garantie.\n\nLa version complète est débloquée par un achat intégré unique, sans abonnement. Les droits d’accès déjà acquis sont conservés.\n\nLe prix applicable est affiché par la boutique concernée.\n\nLes droits légaux des consommateurs restent inchangés.\n\nMise à jour : 07.12.2026";
    }
    if (identical(this, UiTranslations.it)) {
      return "BPT 121 Taxi Theorie è un’app indipendente per la preparazione all’esame teorico svizzero BPT 121.\n\nLe 500 domande del catalogo 2027 sono domande di esercitazione e non quesiti ufficiali pubblicati dalle autorità.\n\nL’app non sostituisce l’esame ufficiale né l’iscrizione presso l’autorità competente. Il superamento dell’esame non è garantito.\n\nLa versione completa viene sbloccata con un unico acquisto in-app, senza abbonamento. I diritti di accesso già acquisiti rimangono validi.\n\nIl prezzo applicabile è indicato nello store.\n\nI diritti legali dei consumatori restano invariati.\n\nAggiornamento: 07.12.2026";
    }
    return "BPT 121 Taxi Theorie ist eine unabhängige Lernsoftware zur Vorbereitung auf die schweizerische BPT-121-Theorieprüfung.\n\nDie 500 Übungsfragen des Katalogs 2027 dienen der Prüfungsvorbereitung. Sie sind keine offiziell herausgegebenen Prüfungsfragen.\n\nDie App ersetzt weder die amtliche Prüfung noch die Anmeldung bei der zuständigen Behörde. Ein Prüfungserfolg wird nicht garantiert.\n\nDie Vollversion wird durch einen einmaligen In-App-Kauf freigeschaltet. Es besteht kein Abonnement. Bereits erworbene Zugangsrechte bleiben erhalten.\n\nDer verbindliche Kaufpreis wird vom jeweiligen App Store angezeigt.\n\nGesetzliche Verbraucherrechte bleiben unberührt.\n\nStand: 07.12.2026";
  }

  String get localizedLegalClose {
    if (identical(this, UiTranslations.fr)) return "Fermer";
    if (identical(this, UiTranslations.it)) return "Chiudi";
    return "Schliessen";
  }

  String get localizedPrivacyTitle {
    if (identical(this, UiTranslations.fr)) return "Confidentialité";
    if (identical(this, UiTranslations.it)) return "Privacy";
    return "Datenschutz";
  }

  String get localizedTermsTitle {
    if (identical(this, UiTranslations.fr)) return "Conditions d’utilisation";
    if (identical(this, UiTranslations.it)) return "Condizioni di utilizzo";
    return "Nutzungsbedingungen (AGB)";
  }
}

extension ReleasePurchaseMessages on UiTranslations {
  String get releaseRestoreActive {
    if (identical(this, UiTranslations.fr)) {
      return "Votre version complète BPT 121 est active. Vous avez accès aux 500 questions.";
    }
    if (identical(this, UiTranslations.it)) {
      return "La versione completa BPT 121 è attiva. Hai accesso a tutte le 500 domande.";
    }
    return "Ihre BPT 121 Vollversion ist aktiv. Alle 500 Übungsfragen stehen zur Verfügung.";
  }

  String get releaseRestorePending {
    if (identical(this, UiTranslations.fr)) {
      return "Aucun achat confirmé pour le moment. Vérifiez votre connexion et votre compte App Store ou Google Play, puis réessayez.";
    }
    if (identical(this, UiTranslations.it)) {
      return "Nessun acquisto confermato al momento. Verifica la connessione e il tuo account App Store o Google Play, quindi riprova.";
    }
    return "Derzeit wurde kein Kauf bestätigt. Prüfen Sie Ihre Internetverbindung und Ihr App-Store- oder Google-Play-Konto und versuchen Sie es erneut.";
  }

  String get releaseStoreError {
    if (identical(this, UiTranslations.fr)) {
      return "Achat indisponible pour le moment. Veuillez réessayer.";
    }
    if (identical(this, UiTranslations.it)) {
      return "Acquisto momentaneamente non disponibile. Riprova.";
    }
    return "Der Kauf ist derzeit nicht verfügbar. Bitte versuchen Sie es erneut.";
  }
}

extension ReleaseExamTranslations on UiTranslations {
  String get releaseTimerDescription {
    if (identical(this, UiTranslations.fr)) {
      return "Examens aléatoires illimités avec chronomètre de 45 minutes.";
    }
    if (identical(this, UiTranslations.it)) {
      return "Esami casuali illimitati con timer di 45 minuti.";
    }
    return "Unbegrenzte Zufallsprüfungen mit realem 45-Minuten-Timer.";
  }

  String get releaseFullExam {
    if (identical(this, UiTranslations.fr)) {
      return "Simulation complète";
    }
    if (identical(this, UiTranslations.it)) {
      return "Simulazione completa";
    }
    return "Offizielle Vollprüfung";
  }

  String get releaseExamRules {
    if (identical(this, UiTranslations.fr)) {
      return "Règles officielles de l'examen";
    }
    if (identical(this, UiTranslations.it)) {
      return "Regole ufficiali dell'esame";
    }
    return "Offizielle Prüfungsregeln";
  }

  String get releaseThirtyQuestions {
    if (identical(this, UiTranslations.fr)) {
      return "30 questions (A, B, C)";
    }
    if (identical(this, UiTranslations.it)) {
      return "30 domande (A, B, C)";
    }
    return "30 Fragen (A, B, C)";
  }

  String get releaseExamDuration {
    if (identical(this, UiTranslations.fr)) {
      return "45 minutes pour répondre";
    }
    if (identical(this, UiTranslations.it)) {
      return "45 minuti per rispondere";
    }
    return "45 Minuten Prüfungszeit";
  }

  String get releaseMaximumErrors {
    if (identical(this, UiTranslations.fr)) {
      return "3 erreurs maximum";
    }
    if (identical(this, UiTranslations.it)) {
      return "Massimo 3 errori";
    }
    return "Max. 3 Fehler erlaubt";
  }

  String get releasePassingScore {
    if (identical(this, UiTranslations.fr)) {
      return "Au moins 27 bonnes réponses sur 30 sont nécessaires pour réussir (90 %).";
    }
    if (identical(this, UiTranslations.it)) {
      return "Per superare la prova servono almeno 27 risposte corrette su 30 (90%).";
    }
    return "Mindestens 27 von 30 Fragen müssen für das offizielle Bestehen richtig sein (90%).";
  }

  String get releaseSimulationReview {
    if (identical(this, UiTranslations.fr)) {
      return "Les solutions ne sont pas affichées pendant le test. Les réponses peuvent être vérifiées avant la remise.";
    }
    if (identical(this, UiTranslations.it)) {
      return "Le soluzioni non vengono mostrate durante la prova. Le risposte possono essere controllate prima della consegna.";
    }
    return "Keine Anzeige von Lösungen während des Tests. Fragen können vor Abgabe überprüft werden.";
  }

  String get releaseNoFavorites {
    if (identical(this, UiTranslations.fr)) {
      return "Aucun favori enregistré";
    }
    if (identical(this, UiTranslations.it)) {
      return "Nessun preferito salvato";
    }
    return "Keine Favoriten markiert";
  }

  String get releaseNoMistakes {
    if (identical(this, UiTranslations.fr)) {
      return "Aucune erreur à revoir";
    }
    if (identical(this, UiTranslations.it)) {
      return "Nessun errore da ripassare";
    }
    return "Keine offenen Fehler – Perfekt vorbereitet!";
  }

  String get releaseNoQuestions {
    if (identical(this, UiTranslations.fr)) {
      return "Aucune question";
    }
    if (identical(this, UiTranslations.it)) {
      return "Nessuna domanda";
    }
    return "Keine Fragen";
  }

  String get releaseEmptySelection {
    if (identical(this, UiTranslations.fr)) {
      return "Aucune question disponible dans cette sélection.";
    }
    if (identical(this, UiTranslations.it)) {
      return "Nessuna domanda disponibile in questa selezione.";
    }
    return "Keine Fragen in dieser Auswahl vorhanden.";
  }

  String get releaseEmptyMistakesDescription {
    if (identical(this, UiTranslations.fr)) {
      return "Aucune question incorrecte à revoir pour le moment. Continuez à vous entraîner.";
    }
    if (identical(this, UiTranslations.it)) {
      return "Al momento non ci sono risposte errate da ripassare. Continua a esercitarti.";
    }
    return "Hervorragend! Aktuell sind keine falschen Fragen in Ihrer Fehler-Box gespeichert. Alle bisher geübten Fragen wurden fehlerfrei gelöst.";
  }

  String get releaseEmptyFavoritesDescription {
    if (identical(this, UiTranslations.fr)) {
      return "Aucun favori enregistré. Touchez une étoile pendant un exercice pour retrouver ici les questions importantes.";
    }
    if (identical(this, UiTranslations.it)) {
      return "Nessun preferito salvato. Tocca la stella durante un esercizio per ritrovare qui le domande importanti.";
    }
    return "Noch keine Fragen gemerkt. Tippen Sie während einer Übung oder Prüfung auf den Stern, um wichtige Fragen hier gezielt zu wiederholen.";
  }

  String get releaseTimeExpired {
    if (identical(this, UiTranslations.fr)) {
      return "Temps écoulé ! Le test a été remis automatiquement.";
    }
    if (identical(this, UiTranslations.it)) {
      return "Tempo scaduto! La prova è stata consegnata automaticamente.";
    }
    return "Zeit abgelaufen! Die Prüfung wurde automatisch abgegeben.";
  }

  String get releaseSimulationTitle {
    if (identical(this, UiTranslations.fr)) {
      return "Simulation BPT 121";
    }
    if (identical(this, UiTranslations.it)) {
      return "Simulazione BPT 121";
    }
    return "BPT 121 Prüfungssimulation";
  }

  String get releaseRepeatWrong {
    if (identical(this, UiTranslations.fr)) {
      return "Revoir les réponses incorrectes";
    }
    if (identical(this, UiTranslations.it)) {
      return "Ripassare le risposte errate";
    }
    return "Falsche Fragen wiederholen";
  }

  String get releasePracticeExam {
    if (identical(this, UiTranslations.fr)) {
      return "Examen blanc BPT 121";
    }
    if (identical(this, UiTranslations.it)) {
      return "Esame di prova BPT 121";
    }
    return "BPT 121 Probeprüfung";
  }

  String get releaseQuestionOverview {
    if (identical(this, UiTranslations.fr)) {
      return "Aperçu des questions";
    }
    if (identical(this, UiTranslations.it)) {
      return "Riepilogo delle domande";
    }
    return "Fragenübersicht";
  }
}

extension ReleaseProfileTranslations on UiTranslations {
  String get releaseResetWarning {
    if (identical(this, UiTranslations.fr)) {
      return "Toutes les réponses et statistiques enregistrées seront définitivement supprimées.";
    }
    if (identical(this, UiTranslations.it)) {
      return "Tutte le risposte e le statistiche salvate verranno eliminate definitivamente.";
    }
    return "Alle bisher gelösten Fragen und Statistiken werden unwiderruflich gelöscht.";
  }

  String get releaseCancelAction {
    if (identical(this, UiTranslations.fr)) {
      return "Annuler";
    }
    if (identical(this, UiTranslations.it)) {
      return "Annulla";
    }
    return "Abbrechen";
  }

  String get releaseCloseAction {
    if (identical(this, UiTranslations.fr)) {
      return "Fermer";
    }
    if (identical(this, UiTranslations.it)) {
      return "Chiudi";
    }
    return "Schliessen";
  }

  String get releaseMainEmptyMistakes {
    if (identical(this, UiTranslations.fr)) {
      return "Aucune erreur à revoir pour le moment. Continuez les exercices pour consolider vos connaissances.";
    }
    if (identical(this, UiTranslations.it)) {
      return "Nessun errore da ripassare al momento. Continua a esercitarti per consolidare le tue conoscenze.";
    }
    return "Keine offenen Fehler – Perfekt vorbereitet!\n\nAktuell sind alle geübten Fragen fehlerfrei beantwortet. Wiederholen Sie Prüfungen oder trainieren Sie Themengebiete, um Ihr Wissen weiter zu festigen.";
  }

  String get releaseMainEmptyFavorites {
    if (identical(this, UiTranslations.fr)) {
      return "Aucun favori enregistré. Touchez une étoile pendant un exercice pour retrouver les questions à revoir.";
    }
    if (identical(this, UiTranslations.it)) {
      return "Nessun preferito salvato. Tocca la stella durante un esercizio per ritrovare le domande da ripassare.";
    }
    return "Noch keine Favoriten gespeichert. Tippen Sie während einer Übung oder Probeprüfung auf das Stern-Symbol, um anspruchsvolle Fragen hier für gezieltes Wiederholen abzulegen.";
  }

  String get releaseOfficialExamIntro {
    if (identical(this, UiTranslations.fr)) {
      return "Examen théorique pour le transport professionnel de personnes selon les règles suisses OTR 2 :";
    }
    if (identical(this, UiTranslations.it)) {
      return "Esame teorico per il trasporto professionale di persone secondo le disposizioni svizzere OLR 2:";
    }
    return "Theorieprüfung für den gewerbsmässigen Personentransport nach Schweizer ARV 2 / asa Standard:";
  }

  String get releaseAuthenticityNotice {
    if (identical(this, UiTranslations.fr)) {
      return "Authenticité des questions :\nLes questions officielles originales ne sont généralement pas publiées par les autorités cantonales ni par les services compétents.";
    }
    if (identical(this, UiTranslations.it)) {
      return "Autenticità delle domande:\nLe domande ufficiali originali non vengono generalmente pubblicate dalle autorità cantonali o dagli enti competenti.";
    }
    return "Hinweis zur Fragenauthentizität:\nDie Vereinigung der Strassenverkehrsämter (asa) sowie die kantonalen Behörden veröffentlichen die amtlichen Original-Prüfungsfragen grundsätzlich nicht.";
  }
}

extension ReleaseFinalTranslations on UiTranslations {
  String get releaseResetTitle {
    if (identical(this, UiTranslations.fr)) {
      return "Réinitialiser la progression ?";
    }
    if (identical(this, UiTranslations.it)) {
      return "Azzerare i progressi?";
    }
    return "Lernstand wirklich zurücksetzen?";
  }

  String get releaseResetAction {
    if (identical(this, UiTranslations.fr)) {
      return "Réinitialiser";
    }
    if (identical(this, UiTranslations.it)) {
      return "Azzera";
    }
    return "Zurücksetzen";
  }

  String get releaseResetSuccess {
    if (identical(this, UiTranslations.fr)) {
      return "La progression et les statistiques ont été réinitialisées.";
    }
    if (identical(this, UiTranslations.it)) {
      return "I progressi e le statistiche sono stati azzerati.";
    }
    return "Lernstand und Statistiken wurden zurückgesetzt.";
  }

  String get releaseFavoriteAdded {
    if (identical(this, UiTranslations.fr)) {
      return "Question ajoutée aux favoris";
    }
    if (identical(this, UiTranslations.it)) {
      return "Domanda aggiunta ai preferiti";
    }
    return "Frage zu Favoriten hinzugefügt";
  }

  String get releaseFavoriteRemoved {
    if (identical(this, UiTranslations.fr)) {
      return "Question retirée des favoris";
    }
    if (identical(this, UiTranslations.it)) {
      return "Domanda rimossa dai preferiti";
    }
    return "Frage aus Favoriten entfernt";
  }

  String get releasePracticeFavorites {
    if (identical(this, UiTranslations.fr)) {
      return "Réviser les favoris";
    }
    if (identical(this, UiTranslations.it)) {
      return "Ripassare i preferiti";
    }
    return "Favoriten üben";
  }

  String get releaseNoOpenMistakes {
    if (identical(this, UiTranslations.fr)) {
      return "Aucune erreur à revoir";
    }
    if (identical(this, UiTranslations.it)) {
      return "Nessun errore da ripassare";
    }
    return "Keine offenen Fehler";
  }

  String releaseWrongCount(int count) {
    if (identical(this, UiTranslations.fr)) {
      return "$count questions à revoir";
    }
    if (identical(this, UiTranslations.it)) {
      return "$count domande da ripassare";
    }
    return "$count Fragen zum Wiederholen";
  }

  String releaseFavoriteCount(int count) {
    if (identical(this, UiTranslations.fr)) {
      return "$count questions enregistrées";
    }
    if (identical(this, UiTranslations.it)) {
      return "$count domande salvate";
    }
    return "$count Fragen gespeichert";
  }

  String releaseRequiredScore(int requiredScore, int total) {
    if (identical(this, UiTranslations.fr)) {
      return "Pour réussir, il faut au moins $requiredScore bonnes réponses sur $total.";
    }
    if (identical(this, UiTranslations.it)) {
      return "Per superare la prova servono almeno $requiredScore risposte corrette su $total.";
    }
    return "Zum Bestehen sind mindestens $requiredScore von $total richtigen Antworten erforderlich.";
  }

  String releaseInsufficientPool(int available) {
    if (identical(this, UiTranslations.fr)) {
      return "La simulation de 30 questions en 45 minutes nécessite au moins 30 questions différentes.\n\n$available questions vérifiées sont actuellement disponibles.";
    }
    if (identical(this, UiTranslations.it)) {
      return "La simulazione di 30 domande in 45 minuti richiede almeno 30 domande diverse.\n\nSono attualmente disponibili $available domande verificate.";
    }
    return "Für die Prüfungssimulation mit 30 Fragen und 45 Minuten sind mindestens 30 unterschiedliche Fragen erforderlich.\n\nAktuell stehen $available geprüfte Fragen zur Verfügung.";
  }
}


extension ReleaseFinalExamTranslations on UiTranslations {
  String releaseAnsweredSummary(int answered, int total, int open) {
    if (identical(this, UiTranslations.fr)) return "$answered sur $total réponses · $open sans réponse";
    if (identical(this, UiTranslations.it)) return "$answered di $total risposte · $open senza risposta";
    return "$answered von $total beantwortet · $open offen";
  }

  String get releaseBackOverview {
    if (identical(this, UiTranslations.fr)) return "Retour à la vue d’ensemble";
    if (identical(this, UiTranslations.it)) return "Torna al riepilogo";
    return "Zurück zur Übersicht";
  }

  String get releaseShowResult {
    if (identical(this, UiTranslations.fr)) return "Afficher le résultat";
    if (identical(this, UiTranslations.it)) return "Mostra il risultato";
    return "Ergebnis anzeigen";
  }

  String get releaseExplanationLegal {
    if (identical(this, UiTranslations.fr)) return "Explication et base légale";
    if (identical(this, UiTranslations.it)) return "Spiegazione e base legale";
    return "Erklärung & Rechtsgrundlage";
  }

  String get releasePassedTitle {
    if (identical(this, UiTranslations.fr)) return "Réussi !";
    if (identical(this, UiTranslations.it)) return "Superato!";
    return "Bestanden!";
  }

  String releaseOfficialPassed(int correct) {
    if (identical(this, UiTranslations.fr)) return "Félicitations ! Avec $correct bonnes réponses sur 30, vous avez atteint le seuil de réussite suisse.";
    if (identical(this, UiTranslations.it)) return "Congratulazioni! Con $correct risposte corrette su 30, hai raggiunto la soglia di superamento svizzera.";
    return "Herzlichen Glückwunsch! Sie haben mit $correct von 30 Richtigen den offiziellen Schweizer Standard bestanden.";
  }

  String releaseReviewPosition(int current, int total) {
    if (identical(this, UiTranslations.fr)) return "Révision : question $current sur $total";
    if (identical(this, UiTranslations.it)) return "Revisione: domanda $current di $total";
    return "Überprüfung: Frage $current von $total";
  }

  String get releaseReturnResult {
    if (identical(this, UiTranslations.fr)) return "Retour au résultat";
    if (identical(this, UiTranslations.it)) return "Torna al risultato";
    return "Zum Ergebnis";
  }

  String get releaseUnansweredZero {
    if (identical(this, UiTranslations.fr)) return "Cette question est restée sans réponse (0 point).";
    if (identical(this, UiTranslations.it)) return "Nessuna risposta a questa domanda (0 punti).";
    return "Diese Frage wurde nicht beantwortet (0 Punkte).";
  }

  String get releasePreviousShort {
    if (identical(this, UiTranslations.fr)) return "Précédent";
    if (identical(this, UiTranslations.it)) return "Precedente";
    return "Vorherige";
  }

  String get releaseNextShort {
    if (identical(this, UiTranslations.fr)) return "Suivant";
    if (identical(this, UiTranslations.it)) return "Successiva";
    return "Nächste";
  }

  String get releaseDoneShort {
    if (identical(this, UiTranslations.fr)) return "Terminé";
    if (identical(this, UiTranslations.it)) return "Fine";
    return "Fertig";
  }

}
