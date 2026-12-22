import '../models/content_type.dart';
import '../models/content_data.dart';
import 'api_service.dart';
import '../../features/world/services/country_service.dart';
import '../../features/world/services/department_service.dart';
import '../../features/world/services/pacific_island_service.dart';
import '../../features/world/services/commune_service.dart';
import '../../features/world/services/state_service.dart';
import '../../features/world/services/volcano_service.dart';
import '../../features/world/services/desert_service.dart';
import '../../features/world/services/river_service.dart';
import '../../features/world/services/sea_service.dart';
import '../../features/world/services/mountain_service.dart';
import '../../features/space/services/star_service.dart';
import '../../features/space/services/moon_service.dart';
import '../../features/space/services/mission_service.dart';
import '../../features/space/services/exoplanet_service.dart';
import '../../features/history/services/king_service.dart';
import '../../features/history/services/president_service.dart';
import '../../features/history/services/battle_service.dart';
import '../../features/history/services/diplomatic_scandal_service.dart';
import '../../features/history/services/british_monarch_service.dart';
import '../../features/history/services/ottoman_sultan_service.dart';
import '../../features/history/services/chinese_dynasty_service.dart';
import '../../features/cinema/services/cinema_service.dart';
import '../../features/cinema/services/horror_cinema_service.dart';
import '../../features/cinema/services/banned_cinema_service.dart';
import '../../features/science/services/dinosaur_service.dart';
import '../../features/science/services/chemical_element_service.dart';
import '../../features/science/services/insect_service.dart';
import '../../features/science/services/bird_service.dart';
import '../../features/science/services/mineral_service.dart';
import '../../features/science/services/cloud_service.dart';
import '../../features/science/services/human_bone_service.dart';
import '../../features/art/services/painting_service.dart';
import '../../features/art/services/sculpture_service.dart';
import '../../features/art/services/architecture_service.dart';
import '../../features/art/services/famous_artist_service.dart';
import '../../features/art/services/photographer_service.dart';
import '../../features/art/services/classical_composer_service.dart';
import '../../features/art/services/nobel_prize_service.dart';
import '../../features/celebrity/services/lgbtqia_service.dart';
import '../../features/celebrity/services/pioneer_woman_service.dart';
import '../../features/celebrity/services/legendary_athlete_service.dart';
import '../../features/gaming/services/gaming_anecdote_service.dart';
import '../../features/gaming/services/gaming_nomination_service.dart';
import '../../features/gaming/services/classic_game_service.dart';
import '../../features/gaming/services/worst_game_service.dart';
import '../../features/gaming/services/banned_game_service.dart';
import '../../features/gaming/services/gaming_legend_service.dart';
import '../../features/music/services/music_legend_service.dart';
import '../../features/music/services/album_service.dart';
import '../../features/music/services/instrument_service.dart';
import '../../features/music/services/music_festival_service.dart';
import '../../features/music/services/music_award_service.dart';
import '../../features/music/services/independent_musician_service.dart';
import '../../features/mythology/services/greek_mythology_service.dart';
import '../../features/mythology/services/norse_mythology_service.dart';
import '../../features/mythology/services/egyptian_mythology_service.dart';
import '../../features/mythology/services/mythological_creature_service.dart';
import '../../features/health/services/medical_anecdote_service.dart';
import '../../features/health/services/rare_disorder_service.dart';
import '../../features/health/services/common_health_fact_service.dart';
import '../../features/health/services/common_mental_disorder_service.dart';
import '../../features/health/services/medication_service.dart';
import '../../features/health/services/mental_medication_service.dart';
import '../../features/science/services/species_reproduction_service.dart';
import '../../features/sport/services/sport_record_service.dart';
import '../../features/sport/services/sport_great_woman_service.dart';
import '../../features/sport/services/sport_rivalry_service.dart';
import '../../features/sport/services/sport_legendary_event_service.dart';
import '../../features/sport/services/sport_origin_rule_service.dart';
import '../../features/tech/services/great_invention_service.dart';
import '../../features/tech/services/woman_inventor_service.dart';
import '../../features/tech/services/accidental_invention_service.dart';
import '../../features/tech/services/legendary_inventor_service.dart';
import '../../features/tech/services/everyday_object_service.dart';
import '../../features/tech/services/unsung_inventor_service.dart';

Future<ContentData> fetchDailyContent(
  ContentType type, {
  required ApiService apiService,
}) async {
  switch (type) {
    // ── World ──────────────────────────────────────────────────────────────
    case ContentType.country:          return CountryService().getDailyContent();
    case ContentType.frenchDepartment: return DepartmentService().getDailyContent();
    case ContentType.pacificIsland:    return PacificIslandsService().getDailyContent();
    case ContentType.frenchCommune:    return CommuneService().getDailyContent();
    case ContentType.americanState:    return StateService().getDailyContent();
    case ContentType.volcano:          return VolcanoService().getDailyContent();
    case ContentType.desert:           return DesertService().getDailyContent();
    case ContentType.river:            return RiverService().getDailyContent();
    case ContentType.sea:              return SeaService().getDailyContent();
    case ContentType.mountain:         return MountainService().getDailyContent();
    // ── Space ──────────────────────────────────────────────────────────────
    case ContentType.exoplanet:        return ExoplanetService().getDailyContent();
    case ContentType.star:             return StarService().getDailyContent();
    case ContentType.solarSystemMoon:  return MoonService().getDailyContent();
    case ContentType.spaceMission:     return SpaceMissionService().getDailyContent();
    // ── History ────────────────────────────────────────────────────────────
    case ContentType.kingOfFrance:       return KingService().getDailyContent();
    case ContentType.americanPresident:  return PresidentService().getDailyContent();
    case ContentType.battle:             return BattleService().getDailyContent();
    case ContentType.diplomaticScandal:  return DiplomaticScandalService().getDailyContent();
    case ContentType.britishMonarch:     return BritishMonarchService().getDailyContent();
    case ContentType.ottomanSultan:      return OttomanSultanService().getDailyContent();
    case ContentType.chineseDynasty:     return ChineseDynastyService().getDailyContent();
    // ── Cinema ─────────────────────────────────────────────────────────────
    case ContentType.classicCinema:
    case ContentType.cinema80s90s:
    case ContentType.modernCinema:     return CinemaService(type).getDailyContent();
    case ContentType.horrorCinema:     return HorrorCinemaService().getDailyContent();
    case ContentType.bannedCinema:     return BannedCinemaService().getDailyContent();
    // ── Science (living) ───────────────────────────────────────────────────
    case ContentType.dinosaur:         return DinosaurService().getDailyContent();
    case ContentType.insect:           return InsectService().getDailyContent();
    case ContentType.bird:             return BirdService().getDailyContent();
    // ── Science (non-living) ───────────────────────────────────────────────
    case ContentType.chemicalElement:  return ChemicalElementService().getDailyContent();
    case ContentType.mineral:          return MineralService().getDailyContent();
    case ContentType.cloud:            return CloudService().getDailyContent();
    case ContentType.humanBone:        return HumanBoneService().getDailyContent();
    // ── Art ────────────────────────────────────────────────────────────────
    case ContentType.painting:         return PaintingService().getDailyContent();
    case ContentType.sculpture:        return SculptureService().getDailyContent();
    case ContentType.architecture:     return ArchitectureService().getDailyContent();
    case ContentType.famousArtist:     return FamousArtistService().getDailyContent();
    case ContentType.photographer:     return PhotographerService().getDailyContent();
    case ContentType.classicalComposer:return ClassicalComposerService().getDailyContent();
    case ContentType.nobelPrize:         return NobelPrizeService().getDailyContent();
    // ── Celebrity ──────────────────────────────────────────────────────────
    case ContentType.lgbtqiaPersonality: return LgbtqiaService().getDailyContent();
    case ContentType.pioneerWoman:       return PioneerWomanService().getDailyContent();
    case ContentType.legendaryAthlete:   return LegendaryAthleteService().getDailyContent();
    // ── Gaming ─────────────────────────────────────────────────────────────
    case ContentType.gamingAnecdote:     return GamingAnecdoteService().getDailyContent();
    case ContentType.gamingNomination:   return GamingNominationService().getDailyContent();
    case ContentType.classicGame:        return ClassicGameService().getDailyContent();
    case ContentType.worstGame:          return WorstGameService().getDailyContent();
    case ContentType.bannedGame:         return BannedGameService().getDailyContent();
    case ContentType.gamingLegend:       return GamingLegendService().getDailyContent();
    // ── Music ──────────────────────────────────────────────────────────────
    case ContentType.musicLegend:        return MusicLegendService().getDailyContent();
    case ContentType.album:              return AlbumService().getDailyContent();
    case ContentType.instrument:         return InstrumentService().getDailyContent();
    case ContentType.musicFestival:      return MusicFestivalService().getDailyContent();
    case ContentType.musicAward:         return MusicAwardService().getDailyContent();
    case ContentType.independentMusician: return IndependentMusicianService().getDailyContent();
    // ── Mythology ──────────────────────────────────────────────────────────
    case ContentType.greekMythology:       return GreekMythologyService().getDailyContent();
    case ContentType.norseMythology:       return NorseMythologyService().getDailyContent();
    case ContentType.egyptianMythology:    return EgyptianMythologyService().getDailyContent();
    case ContentType.mythologicalCreature: return MythologicalCreatureService().getDailyContent();
    // ── Health ─────────────────────────────────────────────────────────────
    case ContentType.medicalAnecdote:      return MedicalAnecdoteService().getDailyContent();
    case ContentType.rareDisorder:         return RareDisorderService().getDailyContent();
    case ContentType.commonHealthFact:     return CommonHealthFactService().getDailyContent();
    case ContentType.commonMentalDisorder: return CommonMentalDisorderService().getDailyContent();
    case ContentType.medication:           return MedicationService().getDailyContent();
    case ContentType.mentalMedication:     return MentalMedicationService().getDailyContent();
    case ContentType.speciesReproduction:  return SpeciesReproductionService().getDailyContent();
    // ── Sport ──────────────────────────────────────────────────────────────
    case ContentType.sportRecord:          return SportRecordService().getDailyContent();
    case ContentType.sportGreatWoman:      return SportGreatWomanService().getDailyContent();
    case ContentType.sportRivalry:         return SportRivalryService().getDailyContent();
    case ContentType.sportLegendaryEvent:  return SportLegendaryEventService().getDailyContent();
    case ContentType.sportOriginRule:      return SportOriginRuleService().getDailyContent();
    // ── Tech ───────────────────────────────────────────────────────────────
    case ContentType.greatInvention:       return GreatInventionService().getDailyContent();
    case ContentType.womanInventor:        return WomanInventorService().getDailyContent();
    case ContentType.accidentalInvention:  return AccidentalInventionService().getDailyContent();
    case ContentType.legendaryInventor:    return LegendaryInventorService().getDailyContent();
    case ContentType.everydayObject:       return EverydayObjectService().getDailyContent();
    case ContentType.unsungInventor:       return UnsungInventorService().getDailyContent();
    // ── API-ninjas / HTTP ──────────────────────────────────────────────────
    default:                             return apiService.fetchRemoteContent(type);
  }
}
