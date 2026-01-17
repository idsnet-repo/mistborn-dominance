// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Mistborn Dominance';

  @override
  String get companionApp => 'Companion App';

  @override
  String get onboardingWelcomeTitle => '?Bienvenido a Mistborn Dominance!';

  @override
  String get onboardingWelcomeDescription =>
      'Tu compa?ero digital para gestionar el Dominance Track en Mistborn: Deckbuilding Game.';

  @override
  String get onboardingDominanceTitle => 'Gestiona el Dominance Track';

  @override
  String get onboardingDominanceDescription =>
      'Presiona \"Dominance Up\" para avanzar en el track y activar eventos autom?ticamente.';

  @override
  String get onboardingEventsTitle => 'Eventos Din?micos';

  @override
  String get onboardingEventsDescription =>
      'Los eventos se generan autom?ticamente basados en tu posici?n y las configuraciones activas.';

  @override
  String get onboardingConfigsTitle => 'Configuraciones Personalizables';

  @override
  String get onboardingConfigsDescription =>
      'Importa y exporta archivos de configuraci?n para personalizar completamente los eventos del juego.';

  @override
  String get onboardingReadyTitle => '?Comencemos!';

  @override
  String get onboardingReadyDescription =>
      'Todo est? listo. ?Que disfrutes tu partida de Mistborn: Deckbuilding Game!';

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get onboardingPrevious => 'Anterior';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingStart => 'Comenzar';

  @override
  String errorMessage({required Object details}) {
    return 'Error: $details';
  }

  @override
  String get customBadge => 'Personalizado';

  @override
  String get settingsTooltip => 'Configuraci?n';

  @override
  String get difficultyLabel => 'Dificultad';

  @override
  String get dominanceTrackLabel => 'Dominance Track';

  @override
  String get rowLabel => 'Fila';

  @override
  String get rowTotalSuffix => '/ 16';

  @override
  String get xValueLabel => 'Valor X';

  @override
  String get dominanceUpButton => 'Dominance Up';

  @override
  String get newGameButton => 'Nueva Partida';

  @override
  String get currentEventTitle => 'Evento Actual';

  @override
  String get gameOverTitle => 'JUEGO TERMINADO';

  @override
  String get gameOverDescription =>
      'El Lord Ruler ha triunfado.\n\nLos h?roes han sido derrotados y Luthadel ha ca?do bajo su dominio absoluto.';

  @override
  String get gameOverRetry =>
      'Pulsa \"Nueva Partida\" para intentarlo de nuevo.';

  @override
  String get calmMistMessage =>
      'La bruma permanece en calma... Por ahora.\n\nPulsa \"Dominance Up\" para desencadenar el pr?ximo evento.';

  @override
  String xIncreasedMessage({required Object x}) {
    return 'X se ha incrementado a $x!';
  }

  @override
  String get eventHistoryTitle => 'Historial de Eventos';

  @override
  String get noEventsYetMessage =>
      'Sin eventos a?n.\n\nA medida que avances en el Dominance Track,\nlos eventos aparecer?n aqu?.';

  @override
  String historyRowMessage({required Object row, required Object x}) {
    return 'Fila $row (X=$x)';
  }

  @override
  String get configPageTitle => 'Configuraci?n de Eventos';

  @override
  String get importConfigButton => 'Importar Configuraci?n';

  @override
  String get availableConfigsTitle => 'Configuraciones Disponibles';

  @override
  String get noCustomConfigsMessage =>
      'Aún no hay configuraciones personalizadas.';

  @override
  String get defaultConfigLabel => 'Configuraci?n por defecto';

  @override
  String get customConfigLabel => 'Configuraci?n personalizada';

  @override
  String get exportTooltip => 'Exportar';

  @override
  String get deleteTooltip => 'Eliminar';

  @override
  String get confirmDialogTitle => 'Eliminar Configuraci?n';

  @override
  String confirmDeleteMessage({required Object name}) {
    return '?Est?s seguro de que deseas eliminar \"$name\"?';
  }

  @override
  String get nameDialogTitle => 'Nombre de la Configuraci?n';

  @override
  String get nameDialogHint => 'Ingresa un nombre...';

  @override
  String get cancelButton => 'Cancelar';

  @override
  String get saveButton => 'Guardar';

  @override
  String get confirmButton => 'Confirmar';

  @override
  String get configActivatedMessage => 'Configuraci?n activada';

  @override
  String get configDeletedMessage => 'Configuraci?n eliminada';

  @override
  String configImportedMessage({required Object name}) {
    return 'Configuraci?n \"$name\" importada exitosamente';
  }

  @override
  String errorLoadingConfigs({required Object details}) {
    return 'Error cargando configuraciones: $details';
  }

  @override
  String errorImportingConfig({required Object details}) {
    return 'Error importando archivo: $details';
  }

  @override
  String errorExportingConfig({required Object details}) {
    return 'Error exportando configuraci?n: $details';
  }

  @override
  String errorActivatingConfig({required Object details}) {
    return 'Error activando configuraci?n: $details';
  }

  @override
  String errorDeletingConfig({required Object details}) {
    return 'Error eliminando configuraci?n: $details';
  }

  @override
  String errorGeneric({required Object details}) {
    return 'Error: $details';
  }

  @override
  String invalidJsonError({required Object details}) {
    return 'Archivo JSON inv?lido: $details';
  }

  @override
  String get configMissingDifficultyError =>
      'La configuraci?n debe tener al menos una dificultad';

  @override
  String get configMissingEventsError =>
      'La configuraci?n debe tener al menos un evento';

  @override
  String get deleteDefaultConfigError =>
      'No se puede eliminar la configuraci?n por defecto';

  @override
  String get languageSectionTitle => 'Idioma';

  @override
  String get languageAutoOption => 'Autom?tico (idioma del dispositivo)';

  @override
  String get languageSpanishOption => 'Espa?ol';

  @override
  String get languageEnglishOption => 'Ingl?s';

  @override
  String get languageDutchOption => 'Neerland?s';

  @override
  String shareConfigMessage({required Object name}) {
    return 'Configuraci?n de Mistborn Dominance: $name';
  }

  @override
  String get builtInConfigLabel => 'Configuraci?n integrada';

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
