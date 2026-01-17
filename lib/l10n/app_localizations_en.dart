// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Mistborn Dominance';

  @override
  String get companionApp => 'Companion App';

  @override
  String get onboardingWelcomeTitle => 'Welcome to Mistborn Dominance!';

  @override
  String get onboardingWelcomeDescription =>
      'Your digital companion for managing the Dominance Track in Mistborn: Deckbuilding Game.';

  @override
  String get onboardingDominanceTitle => 'Manage the Dominance Track';

  @override
  String get onboardingDominanceDescription =>
      'Press \"Dominance Up\" to advance the Dominance Track and activate events automatically.';

  @override
  String get onboardingEventsTitle => 'Dynamic Events';

  @override
  String get onboardingEventsDescription =>
      'Events are generated automatically based on your position and active configurations.';

  @override
  String get onboardingConfigsTitle => 'Customizable Configurations';

  @override
  String get onboardingConfigsDescription =>
      'Import and export configuration files to fully customize game events.';

  @override
  String get onboardingReadyTitle => 'Let\'s Begin!';

  @override
  String get onboardingReadyDescription =>
      'Everything is ready. Enjoy your game of Mistborn: Deckbuilding Game!';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingPrevious => 'Previous';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Start';

  @override
  String errorMessage({required Object details}) {
    return 'Error: $details';
  }

  @override
  String get customBadge => 'Custom';

  @override
  String get settingsTooltip => 'Settings';

  @override
  String get difficultyLabel => 'Difficulty';

  @override
  String get dominanceTrackLabel => 'Dominance Track';

  @override
  String get rowLabel => 'Row';

  @override
  String get rowTotalSuffix => '/ 16';

  @override
  String get xValueLabel => 'X Value';

  @override
  String get dominanceUpButton => 'Dominance Up';

  @override
  String get newGameButton => 'New Game';

  @override
  String get currentEventTitle => 'Current Event';

  @override
  String get gameOverTitle => 'GAME OVER';

  @override
  String get gameOverDescription =>
      'The Lord Ruler has triumphed.\n\nThe heroes have been defeated and Luthadel has fallen under his absolute dominion.';

  @override
  String get gameOverRetry => 'Press \"New Game\" to try again.';

  @override
  String get calmMistMessage =>
      'The mist remains calm... for now.\n\nPress \"Dominance Up\" to trigger the next event.';

  @override
  String xIncreasedMessage({required Object x}) {
    return 'X has increased to $x!';
  }

  @override
  String get eventHistoryTitle => 'Event History';

  @override
  String get noEventsYetMessage =>
      'No events yet.\n\nAs you advance on the Dominance Track,\nevents will appear here.';

  @override
  String historyRowMessage({required Object row, required Object x}) {
    return 'Row $row (X=$x)';
  }

  @override
  String get configPageTitle => 'Event Configuration';

  @override
  String get importConfigButton => 'Import Configuration';

  @override
  String get availableConfigsTitle => 'Available Configurations';

  @override
  String get noCustomConfigsMessage => 'No custom configurations yet.';

  @override
  String get defaultConfigLabel => 'Default configuration';

  @override
  String get customConfigLabel => 'Custom configuration';

  @override
  String get exportTooltip => 'Export';

  @override
  String get deleteTooltip => 'Delete';

  @override
  String get confirmDialogTitle => 'Delete Configuration';

  @override
  String confirmDeleteMessage({required Object name}) {
    return 'Are you sure you want to delete \"$name\"?';
  }

  @override
  String get nameDialogTitle => 'Configuration Name';

  @override
  String get nameDialogHint => 'Enter a name...';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get saveButton => 'Save';

  @override
  String get confirmButton => 'Confirm';

  @override
  String get configActivatedMessage => 'Configuration activated';

  @override
  String get configDeletedMessage => 'Configuration deleted';

  @override
  String configImportedMessage({required Object name}) {
    return 'Configuration \"$name\" imported successfully';
  }

  @override
  String errorLoadingConfigs({required Object details}) {
    return 'Error loading configurations: $details';
  }

  @override
  String errorImportingConfig({required Object details}) {
    return 'Error importing file: $details';
  }

  @override
  String errorExportingConfig({required Object details}) {
    return 'Error exporting configuration: $details';
  }

  @override
  String errorActivatingConfig({required Object details}) {
    return 'Error activating configuration: $details';
  }

  @override
  String errorDeletingConfig({required Object details}) {
    return 'Error deleting configuration: $details';
  }

  @override
  String errorGeneric({required Object details}) {
    return 'Error: $details';
  }

  @override
  String invalidJsonError({required Object details}) {
    return 'Invalid JSON file: $details';
  }

  @override
  String get configMissingDifficultyError =>
      'The configuration must have at least one difficulty';

  @override
  String get configMissingEventsError =>
      'The configuration must have at least one event';

  @override
  String get deleteDefaultConfigError =>
      'Cannot delete the default configuration';

  @override
  String get languageSectionTitle => 'Language';

  @override
  String get languageAutoOption => 'Automatic (device language)';

  @override
  String get languageSpanishOption => 'Spanish';

  @override
  String get languageEnglishOption => 'English';

  @override
  String get languageDutchOption => 'Dutch';

  @override
  String shareConfigMessage({required Object name}) {
    return 'Mistborn Dominance configuration: $name';
  }

  @override
  String get builtInConfigLabel => 'Built-in configuration';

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
