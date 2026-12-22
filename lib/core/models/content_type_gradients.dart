part of 'content_type.dart';

extension ContentTypeGradients on ContentType {
  List<Color> get gradient {
    switch (this) {
      case ContentType.anecdote:
        return [const Color(0xFF667eea), const Color(0xFF764ba2)];
      case ContentType.chuckNorris:
        return [const Color(0xFFf85032), const Color(0xFFe73827)];
      case ContentType.celebrityQuote:
        return [const Color(0xFF11998e), const Color(0xFF38ef7d)];
      case ContentType.history:
        return [const Color(0xFFf2994a), const Color(0xFFf2c94c)];
      case ContentType.kingOfFrance:
        return [const Color(0xFF4B0082), const Color(0xFFDAA520)];
      case ContentType.americanPresident:
        return [const Color(0xFF002868), const Color(0xFFBF0A30)];
      case ContentType.historyHub:
        return [const Color(0xFFd4a017), const Color(0xFFf2994a)];
      case ContentType.historyEventsHub:
        return [const Color(0xFF6A0000), const Color(0xFFD4A017)];
      case ContentType.historyCivilizationsHub:
        return [const Color(0xFF311B92), const Color(0xFFFFB300)];
      case ContentType.diplomaticScandal:
        return [const Color(0xFF1A1A2E), const Color(0xFF8B0000)];
      case ContentType.britishMonarch:
        return [const Color(0xFF7B1E3A), const Color(0xFFD4AF37)];
      case ContentType.ottomanSultan:
        return [const Color(0xFF6B0F1A), const Color(0xFFC9A227)];
      case ContentType.chineseDynasty:
        return [const Color(0xFFB7211B), const Color(0xFFF4C430)];
      case ContentType.animals:
        return [const Color(0xFF56ab2f), const Color(0xFFa8e063)];
      case ContentType.country:
        return [const Color(0xFF1a78c2), const Color(0xFF00b4db)];
      case ContentType.frenchDepartment:
        return [const Color(0xFF002395), const Color(0xFFED2939)];
      case ContentType.pacificIsland:
        return [const Color(0xFF006994), const Color(0xFF00C9FF)];
      case ContentType.world:
        return [const Color(0xFF1A237E), const Color(0xFF283593)];
      case ContentType.exoplanet:
        return [const Color(0xFF0F0C29), const Color(0xFF302B63)];
      case ContentType.star:
        return [const Color(0xFFf7971e), const Color(0xFFffd200)];
      case ContentType.solarSystemMoon:
        return [const Color(0xFF4b6cb7), const Color(0xFF182848)];
      case ContentType.space:
        return [const Color(0xFF0F0C29), const Color(0xFF24243e)];
      case ContentType.cinemaHub:
        return [const Color(0xFF1a1a2e), const Color(0xFF8B0000)];
      case ContentType.classicCinema:
        return [const Color(0xFF3E1F00), const Color(0xFFB8860B)];
      case ContentType.cinema80s90s:
        return [const Color(0xFF7B2FBE), const Color(0xFFFF6B35)];
      case ContentType.modernCinema:
        return [const Color(0xFF1a1a2e), const Color(0xFFE94560)];
      case ContentType.horrorCinema:
        return [const Color(0xFF0D0D0D), const Color(0xFF8B0000)];
      case ContentType.bannedCinema:
        return [const Color(0xFF3B0000), const Color(0xFFB91C1C)];
      case ContentType.celebrityHub:
        return [const Color(0xFF11998e), const Color(0xFF71B280)];
      case ContentType.scienceHub:
        return [const Color(0xFF134E5E), const Color(0xFF71B280)];
      case ContentType.dinosaur:
        return [const Color(0xFF4B3621), const Color(0xFF8B6914)];
      case ContentType.spaceMission:
        return [const Color(0xFF0F0C29), const Color(0xFF302B63)];
      case ContentType.battle:
        return [const Color(0xFF7B0000), const Color(0xFFB71C1C)];
      case ContentType.artHub:
        return [const Color(0xFF4A148C), const Color(0xFF7B1FA2)];
      case ContentType.painting:
        return [const Color(0xFF4A148C), const Color(0xFFAB47BC)];
      case ContentType.sculpture:
        return [const Color(0xFF546E7A), const Color(0xFF78909C)];
      case ContentType.architecture:
        return [const Color(0xFF1565C0), const Color(0xFF0288D1)];
      case ContentType.famousArtist:
        return [const Color(0xFFAD1457), const Color(0xFFE91E63)];
      case ContentType.photographer:
        return [const Color(0xFF263238), const Color(0xFF455A64)];
      case ContentType.classicalComposer:
        return [const Color(0xFF4A148C), const Color(0xFF1A237E)];
      case ContentType.nobelPrize:
        return [const Color(0xFFB8860B), const Color(0xFFDAA520)];
      case ContentType.frenchCommune:
        return [const Color(0xFF002395), const Color(0xFF1565C0)];
      case ContentType.americanState:
        return [const Color(0xFF002868), const Color(0xFFBF0A30)];
      case ContentType.scienceLivingHub:
        return [const Color(0xFF1B5E20), const Color(0xFF388E3C)];
      case ContentType.scienceNonLivingHub:
        return [const Color(0xFF0D47A1), const Color(0xFF1565C0)];
      case ContentType.artWorksHub:
        return [const Color(0xFF512DA8), const Color(0xFF7E57C2)];
      case ContentType.artArtistsHub:
        return [const Color(0xFFAD1457), const Color(0xFFE91E63)];
      case ContentType.chemicalElement:
        return [const Color(0xFF1A237E), const Color(0xFF283593)];
      case ContentType.volcano:
        return [const Color(0xFF7B0000), const Color(0xFFB71C1C)];
      case ContentType.insect:
        return [const Color(0xFF1B5E20), const Color(0xFF66BB6A)];
      case ContentType.bird:
        return [const Color(0xFF0277BD), const Color(0xFF29B6F6)];
      case ContentType.mineral:
        return [const Color(0xFF37474F), const Color(0xFF7B1FA2)];
      case ContentType.cloud:
        return [const Color(0xFF0D47A1), const Color(0xFF42A5F5)];
      case ContentType.humanBone:
        return [const Color(0xFF004D40), const Color(0xFF26A69A)];
      case ContentType.territoriesHub:
        return [const Color(0xFF1A237E), const Color(0xFF0288D1)];
      case ContentType.naturalWondersHub:
        return [const Color(0xFF2E7D32), const Color(0xFF795548)];
      case ContentType.humorHub:
        return [const Color(0xFFFF6D00), const Color(0xFFFF9100)];
      case ContentType.personalityHub:
        return [const Color(0xFF4A148C), const Color(0xFFAD1457)];
      case ContentType.lgbtqiaPersonality:
        return [const Color(0xFF880E4F), const Color(0xFF6A1B9A)];
      case ContentType.pioneerWoman:
        return [const Color(0xFF004D40), const Color(0xFF0277BD)];
      case ContentType.legendaryAthlete:
        return [const Color(0xFF1B4332), const Color(0xFFB7791F)];
      case ContentType.desert:
        return [const Color(0xFFE65100), const Color(0xFFFFB74D)];
      case ContentType.river:
        return [const Color(0xFF0288D1), const Color(0xFF4FC3F7)];
      case ContentType.sea:
        return [const Color(0xFF006064), const Color(0xFF00ACC1)];
      case ContentType.mountain:
        return [const Color(0xFF37474F), const Color(0xFF78909C)];
      case ContentType.gamingHub:
        return [const Color(0xFF0D1117), const Color(0xFF238636)];
      case ContentType.gamesHub:
        return [const Color(0xFF1a1a2e), const Color(0xFF533483)];
      case ContentType.gamersHub:
        return [const Color(0xFF2C003E), const Color(0xFF7B2FBE)];
      case ContentType.gamingAnecdote:
        return [const Color(0xFF0D1117), const Color(0xFF2EA043)];
      case ContentType.gamingNomination:
        return [const Color(0xFF3D2900), const Color(0xFFD4A017)];
      case ContentType.classicGame:
        return [const Color(0xFF1a0533), const Color(0xFF6B21A8)];
      case ContentType.worstGame:
        return [const Color(0xFF1A0000), const Color(0xFFDC2626)];
      case ContentType.bannedGame:
        return [const Color(0xFF3B0000), const Color(0xFFB91C1C)];
      case ContentType.gamingLegend:
        return [const Color(0xFF1B2838), const Color(0xFF66C0F4)];
      case ContentType.musicHub:
        return [const Color(0xFF6A0DAD), const Color(0xFFFF1493)];
      case ContentType.musicArtistsHub:
        return [const Color(0xFFC2185B), const Color(0xFFE91E63)];
      case ContentType.musicWorksHub:
        return [const Color(0xFF6A1B9A), const Color(0xFF9C27B0)];
      case ContentType.musicLegend:
        return [const Color(0xFF232526), const Color(0xFFE94057)];
      case ContentType.album:
        return [const Color(0xFF232526), const Color(0xFF414345)];
      case ContentType.instrument:
        return [const Color(0xFF8E2DE2), const Color(0xFF4A00E0)];
      case ContentType.musicFestival:
        return [const Color(0xFFFF512F), const Color(0xFFF09819)];
      case ContentType.musicAward:
        return [const Color(0xFFB8860B), const Color(0xFFFFD700)];
      case ContentType.independentMusician:
        return [const Color(0xFF16222A), const Color(0xFF3A6073)];
      case ContentType.mythologyHub:
        return [const Color(0xFF2C3E50), const Color(0xFF4A00E0)];
      case ContentType.greekMythology:
        return [const Color(0xFF1E3C72), const Color(0xFF2A5298)];
      case ContentType.norseMythology:
        return [const Color(0xFF0F2027), const Color(0xFF2C5364)];
      case ContentType.egyptianMythology:
        return [const Color(0xFFC9A227), const Color(0xFF8B5A2B)];
      case ContentType.mythologicalCreature:
        return [const Color(0xFF3A1C71), const Color(0xFFD76D77)];
      case ContentType.healthHub:
        return [const Color(0xFF00B09B), const Color(0xFF96C93D)];
      case ContentType.healthGeneralHub:
        return [const Color(0xFFEB3349), const Color(0xFFF45C43)];
      case ContentType.mentalHealthHub:
        return [const Color(0xFF396AFC), const Color(0xFF2948FF)];
      case ContentType.medicalAnecdote:
        return [const Color(0xFF43C6AC), const Color(0xFF191654)];
      case ContentType.rareDisorder:
        return [const Color(0xFF654EA3), const Color(0xFFEAAFC8)];
      case ContentType.commonHealthFact:
        return [const Color(0xFF56CCF2), const Color(0xFF2F80ED)];
      case ContentType.commonMentalDisorder:
        return [const Color(0xFF7F7FD5), const Color(0xFF86A8E7)];
      case ContentType.medication:
        return [const Color(0xFF11998E), const Color(0xFF38EF7D)];
      case ContentType.mentalMedication:
        return [const Color(0xFF5F2C82), const Color(0xFF49A09D)];
      case ContentType.speciesReproduction:
        return [const Color(0xFF11998E), const Color(0xFF2ECC71)];
      case ContentType.sportHub:
        return [const Color(0xFF1A0000), const Color(0xFFD32F2F)];
      case ContentType.sportExploitsHub:
        return [const Color(0xFF2B0A00), const Color(0xFFE64A19)];
      case ContentType.sportAthletesHub:
        return [const Color(0xFF1A0011), const Color(0xFFC2185B)];
      case ContentType.sportRecord:
        return [const Color(0xFFEB3349), const Color(0xFFF45C43)];
      case ContentType.sportGreatWoman:
        return [const Color(0xFF4A0E2E), const Color(0xFFAD1457)];
      case ContentType.sportRivalry:
        return [const Color(0xFF1A237E), const Color(0xFFB71C1C)];
      case ContentType.sportLegendaryEvent:
        return [const Color(0xFF4A148C), const Color(0xFFFF6F00)];
      case ContentType.sportOriginRule:
        return [const Color(0xFF3E2723), const Color(0xFF8D6E63)];
      case ContentType.techHub:
        return [const Color(0xFF00201C), const Color(0xFF00897B)];
      case ContentType.techInventionsHub:
        return [const Color(0xFF001F2B), const Color(0xFF0288D1)];
      case ContentType.greatInvention:
        return [const Color(0xFF0F4C5C), const Color(0xFF00A896)];
      case ContentType.techInventorsHub:
        return [const Color(0xFF1A0A2B), const Color(0xFF7B1FA2)];
      case ContentType.womanInventor:
        return [const Color(0xFF4A148C), const Color(0xFFAB47BC)];
      case ContentType.accidentalInvention:
        return [const Color(0xFF3E1F00), const Color(0xFFF57C00)];
      case ContentType.legendaryInventor:
        return [const Color(0xFF1A1040), const Color(0xFF5E35B1)];
      case ContentType.everydayObject:
        return [const Color(0xFF0B2E13), const Color(0xFF43A047)];
      case ContentType.unsungInventor:
        return [const Color(0xFF002A2E), const Color(0xFF00838F)];
    }
  }
}
