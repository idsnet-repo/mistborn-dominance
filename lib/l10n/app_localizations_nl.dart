// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Mistborn Dominance';

  @override
  String get companionApp => 'Companion App';

  @override
  String get onboardingWelcomeTitle => 'Welkom bij Mistborn Dominance!';

  @override
  String get onboardingWelcomeDescription =>
      'Jouw digitale metgezel voor het beheren van de Dominance Track in Mistborn: Deckbuilding Game.';

  @override
  String get onboardingDominanceTitle => 'Beheer de Dominance Track';

  @override
  String get onboardingDominanceDescription =>
      'Druk op \"Dominance Up\" om de Dominance Track te verhogen en events automatisch te activeren.';

  @override
  String get onboardingEventsTitle => 'Dynamische Evenementen';

  @override
  String get onboardingEventsDescription =>
      'Evenementen worden automatisch gegenereerd op basis van jouw positie en de actieve configuraties.';

  @override
  String get onboardingConfigsTitle => 'Aanpasbare Configuraties';

  @override
  String get onboardingConfigsDescription =>
      'Importeer en exporteer configuratiebestanden om de evenementen van het spel volledig aan te passen.';

  @override
  String get onboardingReadyTitle => 'Laten we beginnen!';

  @override
  String get onboardingReadyDescription =>
      'Alles is klaar. Veel plezier met je spel Mistborn: Deckbuilding Game!';

  @override
  String get onboardingSkip => 'Overslaan';

  @override
  String get onboardingPrevious => 'Vorige';

  @override
  String get onboardingNext => 'Volgende';

  @override
  String get onboardingStart => 'Beginnen';

  @override
  String errorMessage({required Object details}) {
    return 'Fout: $details';
  }

  @override
  String get customBadge => 'Aangepast';

  @override
  String get settingsTooltip => 'Instellingen';

  @override
  String get difficultyLabel => 'Moeilijkheidsgraad';

  @override
  String get dominanceTrackLabel => 'Dominance Track';

  @override
  String get rowLabel => 'Rij';

  @override
  String get rowTotalSuffix => '/ 16';

  @override
  String get xValueLabel => 'X-waarde';

  @override
  String get dominanceUpButton => 'Dominance Up';

  @override
  String get newGameButton => 'Nieuw Spel';

  @override
  String get currentEventTitle => 'Huidig Evenement';

  @override
  String get gameOverTitle => 'GAME OVER';

  @override
  String get gameOverDescription =>
      'De Lord Ruler heeft gezegevierd.\n\nDe helden zijn verslagen en Luthadel is onderworpen aan zijn absolute heerschappij.';

  @override
  String get gameOverRetry =>
      'Druk op \"Nieuw Spel\" om het opnieuw te proberen.';

  @override
  String get calmMistMessage =>
      'De mist blijft kalm... voorlopig.\n\nDruk op \"Dominance Up\" om het volgende event te activeren.';

  @override
  String xIncreasedMessage({required Object x}) {
    return 'X is verhoogd naar $x!';
  }

  @override
  String get eventHistoryTitle => 'Evenementengeschiedenis';

  @override
  String get noEventsYetMessage =>
      'Nog geen evenementen.\n\nNaarmate je verder komt op de Dominance Track,\nzullen de evenementen hier verschijnen.';

  @override
  String historyRowMessage({required Object row, required Object x}) {
    return 'Rij $row (X=$x)';
  }

  @override
  String get configPageTitle => 'Evenementeninstellingen';

  @override
  String get importConfigButton => 'Configuratie Importeren';

  @override
  String get availableConfigsTitle => 'Beschikbare Configuraties';

  @override
  String get noCustomConfigsMessage => 'Nog geen aangepaste configuraties.';

  @override
  String get defaultConfigLabel => 'Standaardconfiguratie';

  @override
  String get customConfigLabel => 'Aangepaste configuratie';

  @override
  String get exportTooltip => 'Exporteren';

  @override
  String get deleteTooltip => 'Verwijderen';

  @override
  String get confirmDialogTitle => 'Configuratie Verwijderen';

  @override
  String confirmDeleteMessage({required Object name}) {
    return 'Weet je zeker dat je \"$name\" wilt verwijderen?';
  }

  @override
  String get nameDialogTitle => 'Naam van de Configuratie';

  @override
  String get nameDialogHint => 'Voer een naam in...';

  @override
  String get cancelButton => 'Annuleren';

  @override
  String get saveButton => 'Opslaan';

  @override
  String get confirmButton => 'Bevestigen';

  @override
  String get configActivatedMessage => 'Configuratie geactiveerd';

  @override
  String get configDeletedMessage => 'Configuratie verwijderd';

  @override
  String configImportedMessage({required Object name}) {
    return 'Configuratie \"$name\" succesvol geÃ¯mporteerd';
  }

  @override
  String errorLoadingConfigs({required Object details}) {
    return 'Fout bij het laden van configuraties: $details';
  }

  @override
  String errorImportingConfig({required Object details}) {
    return 'Fout bij het importeren van bestand: $details';
  }

  @override
  String errorExportingConfig({required Object details}) {
    return 'Fout bij het exporteren van configuratie: $details';
  }

  @override
  String errorActivatingConfig({required Object details}) {
    return 'Fout bij het activeren van configuratie: $details';
  }

  @override
  String errorDeletingConfig({required Object details}) {
    return 'Fout bij het verwijderen van configuratie: $details';
  }

  @override
  String errorGeneric({required Object details}) {
    return 'Fout: $details';
  }

  @override
  String invalidJsonError({required Object details}) {
    return 'Ongeldig JSON-bestand: $details';
  }

  @override
  String get configMissingDifficultyError =>
      'De configuratie moet ten minste Ã©Ã©n moeilijkheidsgraad hebben';

  @override
  String get configMissingEventsError =>
      'De configuratie moet ten minste Ã©Ã©n evenement hebben';

  @override
  String get deleteDefaultConfigError =>
      'De standaardconfiguratie kan niet worden verwijderd';

  @override
  String get languageSectionTitle => 'Taal';

  @override
  String get languageAutoOption => 'Automatisch (taal van het apparaat)';

  @override
  String get languageSpanishOption => 'Spaans';

  @override
  String get languageEnglishOption => 'Engels';

  @override
  String get languageDutchOption => 'Nederlands';

  @override
  String shareConfigMessage({required Object name}) {
    return 'Mistborn Dominance-configuratie: $name';
  }

  @override
  String get builtInConfigLabel => 'Ingebouwde configuratie';

  @override
  String get trackIntroName => 'Intro';

  @override
  String get trackStandardAName => 'Standard A';

  @override
  String get trackStandardBName => 'Standard B';

  @override
  String get trackHardAName => 'Hard A';

  @override
  String get trackHardBName => 'Hard B';

  @override
  String get trackExtremeName => 'Extreme';
}
