part of 'content_type.dart';

extension ContentTypeAccentColors on ContentType {
  Color get accentColor {
    switch (this) {
      case ContentType.exoplanet:
      case ContentType.space:
        return const Color(0xFF9B6DFF);
      case ContentType.historyEventsHub:
        return const Color(0xFFFFCA28);
      case ContentType.historyCivilizationsHub:
        return const Color(0xFFFFD54F);
      case ContentType.diplomaticScandal:
        return const Color(0xFFFF8A65);
      case ContentType.britishMonarch:
        return const Color(0xFFFFD700);
      case ContentType.ottomanSultan:
        return const Color(0xFFF2C94C);
      case ContentType.chineseDynasty:
        return const Color(0xFFFFD54F);
      case ContentType.star:
        return const Color(0xFFffd200);
      case ContentType.solarSystemMoon:
        return const Color(0xFF90CAF9);
      case ContentType.cinemaHub:
      case ContentType.classicCinema:
      case ContentType.cinema80s90s:
      case ContentType.modernCinema:
        return const Color(0xFFFFD700);
      case ContentType.spaceMission:
        return const Color(0xFF9B6DFF);
      case ContentType.battle:
        return const Color(0xFFFF6B6B);
      case ContentType.kingOfFrance:
        return const Color(0xFFDAA520);
      case ContentType.americanPresident:
        return const Color(0xFFBF0A30);
      case ContentType.frenchDepartment:
        return const Color(0xFFED2939);
      case ContentType.sculpture:
        return const Color(0xFFB0BEC5);
      case ContentType.architecture:
        return const Color(0xFF4FC3F7);
      case ContentType.famousArtist:
        return const Color(0xFFF48FB1);
      case ContentType.photographer:
        return const Color(0xFF90A4AE);
      case ContentType.classicalComposer:
        return const Color(0xFFB39DDB);
      case ContentType.nobelPrize:
        return const Color(0xFFFFD700);
      case ContentType.gamingHub:
      case ContentType.gamesHub:
      case ContentType.gamingAnecdote:
      case ContentType.classicGame:
        return const Color(0xFF4ADE80);
      case ContentType.gamersHub:
      case ContentType.gamingLegend:
        return const Color(0xFF66C0F4);
      case ContentType.legendaryAthlete:
        return const Color(0xFFFFC107);
      case ContentType.sportHub:
        return const Color(0xFFFF6B6B);
      case ContentType.sportGreatWoman:
        return const Color(0xFFFF6FA5);
      case ContentType.sportRivalry:
        return const Color(0xFFFFD740);
      case ContentType.sportLegendaryEvent:
        return const Color(0xFFFFCA28);
      case ContentType.sportOriginRule:
        return const Color(0xFFFFD54F);
      case ContentType.sportExploitsHub:
        return const Color(0xFFFFAB40);
      case ContentType.sportAthletesHub:
        return const Color(0xFFFF80AB);
      case ContentType.techHub:
        return const Color(0xFF4DD0E1);
      case ContentType.techInventionsHub:
        return const Color(0xFF81D4FA);
      case ContentType.greatInvention:
        return const Color(0xFF64FFDA);
      case ContentType.techInventorsHub:
        return const Color(0xFFCE93D8);
      case ContentType.womanInventor:
        return const Color(0xFFE1BEE7);
      case ContentType.accidentalInvention:
        return const Color(0xFFFFCC80);
      case ContentType.legendaryInventor:
        return const Color(0xFFFFD54F);
      case ContentType.everydayObject:
        return const Color(0xFFA5D6A7);
      case ContentType.unsungInventor:
        return const Color(0xFF80DEEA);
      case ContentType.gamingNomination:
        return const Color(0xFFD4A017);
      case ContentType.worstGame:
      case ContentType.bannedGame:
      case ContentType.bannedCinema:
        return const Color(0xFFEF4444);
      case ContentType.horrorCinema:
        return const Color(0xFFFF6B6B);
      case ContentType.independentMusician:
        return const Color(0xFF80D8FF);
      case ContentType.musicLegend:
        return const Color(0xFFFFD700);
      case ContentType.album:
        return const Color(0xFFB0BEC5);
      case ContentType.norseMythology:
        return const Color(0xFF7FDBFF);
      case ContentType.greekMythology:
        return const Color(0xFF64B5F6);
      case ContentType.mythologicalCreature:
        return const Color(0xFFFF8FA3);
      case ContentType.mentalMedication:
        return const Color(0xFFB39DDB);
      case ContentType.instrument:
        return const Color(0xFFCE93D8);
      case ContentType.rareDisorder:
        return const Color(0xFFEAAFC8);
      case ContentType.mountain:
        return const Color(0xFFB0BEC5);
      default:
        return gradient[0];
    }
  }
}
