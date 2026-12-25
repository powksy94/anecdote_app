import '../../../generated/app_localizations.dart';

/// English timing labels found in cinema quote details (⏱️ line) mapped to the
/// current UI language. Longer labels come first so "Opening act" is replaced
/// before "Opening".
Map<String, String> cinemaTimingLabels(AppLocalizations loc) => {
      'Opening act': loc.cinemaTimingOpeningAct,
      'Final scene': loc.cinemaTimingFinalScene,
      'Final act': loc.cinemaTimingFinalAct,
      'Opening': loc.cinemaTimingOpening,
      'Title card': loc.cinemaTimingTitleCard,
      'Climax': loc.cinemaTimingClimax,
      'Act 1': loc.cinemaTimingAct1,
      'Act 2': loc.cinemaTimingAct2,
      'Act 3': loc.cinemaTimingAct3,
    };
