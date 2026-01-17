import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_nl.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('nl'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'Mistborn Dominance'**
  String get appTitle;

  /// No description provided for @companionApp.
  ///
  /// In es, this message translates to:
  /// **'Companion App'**
  String get companionApp;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In es, this message translates to:
  /// **'?Bienvenido a Mistborn Dominance!'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeDescription.
  ///
  /// In es, this message translates to:
  /// **'Tu compa?ero digital para gestionar el Dominance Track en Mistborn: Deckbuilding Game.'**
  String get onboardingWelcomeDescription;

  /// No description provided for @onboardingDominanceTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestiona el Dominance Track'**
  String get onboardingDominanceTitle;

  /// No description provided for @onboardingDominanceDescription.
  ///
  /// In es, this message translates to:
  /// **'Presiona \"Dominance Up\" para avanzar en el track y activar eventos autom?ticamente.'**
  String get onboardingDominanceDescription;

  /// No description provided for @onboardingEventsTitle.
  ///
  /// In es, this message translates to:
  /// **'Eventos Din?micos'**
  String get onboardingEventsTitle;

  /// No description provided for @onboardingEventsDescription.
  ///
  /// In es, this message translates to:
  /// **'Los eventos se generan autom?ticamente basados en tu posici?n y las configuraciones activas.'**
  String get onboardingEventsDescription;

  /// No description provided for @onboardingConfigsTitle.
  ///
  /// In es, this message translates to:
  /// **'Configuraciones Personalizables'**
  String get onboardingConfigsTitle;

  /// No description provided for @onboardingConfigsDescription.
  ///
  /// In es, this message translates to:
  /// **'Importa y exporta archivos de configuraci?n para personalizar completamente los eventos del juego.'**
  String get onboardingConfigsDescription;

  /// No description provided for @onboardingReadyTitle.
  ///
  /// In es, this message translates to:
  /// **'?Comencemos!'**
  String get onboardingReadyTitle;

  /// No description provided for @onboardingReadyDescription.
  ///
  /// In es, this message translates to:
  /// **'Todo est? listo. ?Que disfrutes tu partida de Mistborn: Deckbuilding Game!'**
  String get onboardingReadyDescription;

  /// No description provided for @onboardingSkip.
  ///
  /// In es, this message translates to:
  /// **'Omitir'**
  String get onboardingSkip;

  /// No description provided for @onboardingPrevious.
  ///
  /// In es, this message translates to:
  /// **'Anterior'**
  String get onboardingPrevious;

  /// No description provided for @onboardingNext.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get onboardingNext;

  /// No description provided for @onboardingStart.
  ///
  /// In es, this message translates to:
  /// **'Comenzar'**
  String get onboardingStart;

  /// No description provided for @errorMessage.
  ///
  /// In es, this message translates to:
  /// **'Error: {details}'**
  String errorMessage({required Object details});

  /// No description provided for @customBadge.
  ///
  /// In es, this message translates to:
  /// **'Personalizado'**
  String get customBadge;

  /// No description provided for @settingsTooltip.
  ///
  /// In es, this message translates to:
  /// **'Configuraci?n'**
  String get settingsTooltip;

  /// No description provided for @difficultyLabel.
  ///
  /// In es, this message translates to:
  /// **'Dificultad'**
  String get difficultyLabel;

  /// No description provided for @dominanceTrackLabel.
  ///
  /// In es, this message translates to:
  /// **'Dominance Track'**
  String get dominanceTrackLabel;

  /// No description provided for @rowLabel.
  ///
  /// In es, this message translates to:
  /// **'Fila'**
  String get rowLabel;

  /// No description provided for @rowTotalSuffix.
  ///
  /// In es, this message translates to:
  /// **'/ 16'**
  String get rowTotalSuffix;

  /// No description provided for @xValueLabel.
  ///
  /// In es, this message translates to:
  /// **'Valor X'**
  String get xValueLabel;

  /// No description provided for @dominanceUpButton.
  ///
  /// In es, this message translates to:
  /// **'Dominance Up'**
  String get dominanceUpButton;

  /// No description provided for @newGameButton.
  ///
  /// In es, this message translates to:
  /// **'Nueva Partida'**
  String get newGameButton;

  /// No description provided for @currentEventTitle.
  ///
  /// In es, this message translates to:
  /// **'Evento Actual'**
  String get currentEventTitle;

  /// No description provided for @gameOverTitle.
  ///
  /// In es, this message translates to:
  /// **'JUEGO TERMINADO'**
  String get gameOverTitle;

  /// No description provided for @gameOverDescription.
  ///
  /// In es, this message translates to:
  /// **'El Lord Ruler ha triunfado.\n\nLos h?roes han sido derrotados y Luthadel ha ca?do bajo su dominio absoluto.'**
  String get gameOverDescription;

  /// No description provided for @gameOverRetry.
  ///
  /// In es, this message translates to:
  /// **'Pulsa \"Nueva Partida\" para intentarlo de nuevo.'**
  String get gameOverRetry;

  /// No description provided for @calmMistMessage.
  ///
  /// In es, this message translates to:
  /// **'La bruma permanece en calma... Por ahora.\n\nPulsa \"Dominance Up\" para desencadenar el pr?ximo evento.'**
  String get calmMistMessage;

  /// No description provided for @xIncreasedMessage.
  ///
  /// In es, this message translates to:
  /// **'X se ha incrementado a {x}!'**
  String xIncreasedMessage({required Object x});

  /// No description provided for @eventHistoryTitle.
  ///
  /// In es, this message translates to:
  /// **'Historial de Eventos'**
  String get eventHistoryTitle;

  /// No description provided for @noEventsYetMessage.
  ///
  /// In es, this message translates to:
  /// **'Sin eventos a?n.\n\nA medida que avances en el Dominance Track,\nlos eventos aparecer?n aqu?.'**
  String get noEventsYetMessage;

  /// No description provided for @historyRowMessage.
  ///
  /// In es, this message translates to:
  /// **'Fila {row} (X={x})'**
  String historyRowMessage({required Object row, required Object x});

  /// No description provided for @configPageTitle.
  ///
  /// In es, this message translates to:
  /// **'Configuraci?n de Eventos'**
  String get configPageTitle;

  /// No description provided for @importConfigButton.
  ///
  /// In es, this message translates to:
  /// **'Importar Configuraci?n'**
  String get importConfigButton;

  /// No description provided for @availableConfigsTitle.
  ///
  /// In es, this message translates to:
  /// **'Configuraciones Disponibles'**
  String get availableConfigsTitle;

  /// No description provided for @noCustomConfigsMessage.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay configuraciones personalizadas.'**
  String get noCustomConfigsMessage;

  /// No description provided for @defaultConfigLabel.
  ///
  /// In es, this message translates to:
  /// **'Configuraci?n por defecto'**
  String get defaultConfigLabel;

  /// No description provided for @customConfigLabel.
  ///
  /// In es, this message translates to:
  /// **'Configuraci?n personalizada'**
  String get customConfigLabel;

  /// No description provided for @exportTooltip.
  ///
  /// In es, this message translates to:
  /// **'Exportar'**
  String get exportTooltip;

  /// No description provided for @deleteTooltip.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get deleteTooltip;

  /// No description provided for @confirmDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar Configuraci?n'**
  String get confirmDialogTitle;

  /// No description provided for @confirmDeleteMessage.
  ///
  /// In es, this message translates to:
  /// **'?Est?s seguro de que deseas eliminar \"{name}\"?'**
  String confirmDeleteMessage({required Object name});

  /// No description provided for @nameDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Nombre de la Configuraci?n'**
  String get nameDialogTitle;

  /// No description provided for @nameDialogHint.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un nombre...'**
  String get nameDialogHint;

  /// No description provided for @cancelButton.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancelButton;

  /// No description provided for @saveButton.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get saveButton;

  /// No description provided for @confirmButton.
  ///
  /// In es, this message translates to:
  /// **'Confirmar'**
  String get confirmButton;

  /// No description provided for @configActivatedMessage.
  ///
  /// In es, this message translates to:
  /// **'Configuraci?n activada'**
  String get configActivatedMessage;

  /// No description provided for @configDeletedMessage.
  ///
  /// In es, this message translates to:
  /// **'Configuraci?n eliminada'**
  String get configDeletedMessage;

  /// No description provided for @configImportedMessage.
  ///
  /// In es, this message translates to:
  /// **'Configuraci?n \"{name}\" importada exitosamente'**
  String configImportedMessage({required Object name});

  /// No description provided for @errorLoadingConfigs.
  ///
  /// In es, this message translates to:
  /// **'Error cargando configuraciones: {details}'**
  String errorLoadingConfigs({required Object details});

  /// No description provided for @errorImportingConfig.
  ///
  /// In es, this message translates to:
  /// **'Error importando archivo: {details}'**
  String errorImportingConfig({required Object details});

  /// No description provided for @errorExportingConfig.
  ///
  /// In es, this message translates to:
  /// **'Error exportando configuraci?n: {details}'**
  String errorExportingConfig({required Object details});

  /// No description provided for @errorActivatingConfig.
  ///
  /// In es, this message translates to:
  /// **'Error activando configuraci?n: {details}'**
  String errorActivatingConfig({required Object details});

  /// No description provided for @errorDeletingConfig.
  ///
  /// In es, this message translates to:
  /// **'Error eliminando configuraci?n: {details}'**
  String errorDeletingConfig({required Object details});

  /// No description provided for @errorGeneric.
  ///
  /// In es, this message translates to:
  /// **'Error: {details}'**
  String errorGeneric({required Object details});

  /// No description provided for @invalidJsonError.
  ///
  /// In es, this message translates to:
  /// **'Archivo JSON inv?lido: {details}'**
  String invalidJsonError({required Object details});

  /// No description provided for @configMissingDifficultyError.
  ///
  /// In es, this message translates to:
  /// **'La configuraci?n debe tener al menos una dificultad'**
  String get configMissingDifficultyError;

  /// No description provided for @configMissingEventsError.
  ///
  /// In es, this message translates to:
  /// **'La configuraci?n debe tener al menos un evento'**
  String get configMissingEventsError;

  /// No description provided for @deleteDefaultConfigError.
  ///
  /// In es, this message translates to:
  /// **'No se puede eliminar la configuraci?n por defecto'**
  String get deleteDefaultConfigError;

  /// No description provided for @languageSectionTitle.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get languageSectionTitle;

  /// No description provided for @languageAutoOption.
  ///
  /// In es, this message translates to:
  /// **'Autom?tico (idioma del dispositivo)'**
  String get languageAutoOption;

  /// No description provided for @languageSpanishOption.
  ///
  /// In es, this message translates to:
  /// **'Espa?ol'**
  String get languageSpanishOption;

  /// No description provided for @languageEnglishOption.
  ///
  /// In es, this message translates to:
  /// **'Ingl?s'**
  String get languageEnglishOption;

  /// No description provided for @languageDutchOption.
  ///
  /// In es, this message translates to:
  /// **'Neerland?s'**
  String get languageDutchOption;

  /// No description provided for @shareConfigMessage.
  ///
  /// In es, this message translates to:
  /// **'Configuraci?n de Mistborn Dominance: {name}'**
  String shareConfigMessage({required Object name});

  /// No description provided for @builtInConfigLabel.
  ///
  /// In es, this message translates to:
  /// **'Configuraci?n integrada'**
  String get builtInConfigLabel;

  /// No description provided for @trackIntroName.
  ///
  /// In es, this message translates to:
  /// **'Intro'**
  String get trackIntroName;

  /// No description provided for @trackStandardAName.
  ///
  /// In es, this message translates to:
  /// **'Standard A'**
  String get trackStandardAName;

  /// No description provided for @trackStandardBName.
  ///
  /// In es, this message translates to:
  /// **'Standard B'**
  String get trackStandardBName;

  /// No description provided for @trackHardAName.
  ///
  /// In es, this message translates to:
  /// **'Hard A'**
  String get trackHardAName;

  /// No description provided for @trackHardBName.
  ///
  /// In es, this message translates to:
  /// **'Hard B'**
  String get trackHardBName;

  /// No description provided for @trackExtremeName.
  ///
  /// In es, this message translates to:
  /// **'Extreme'**
  String get trackExtremeName;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'nl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'nl':
      return AppLocalizationsNl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
