#!/bin/bash
set -e

FORCE=${1:-""}
export PATH="/c/flutter/flutter/bin:$PATH"

generate_if_needed() {
    local script=$1
    local output=$2
    if [ ! -f "$output" ] || [ "$FORCE" = "--force" ]; then
        echo "-> Generating $output..."
        py "$script"
    else
        echo "ok $output exists, skipping"
    fi
}

echo "=== Data generation ==="
# World
generate_if_needed "tools/world/generate_pacific_islands.py" "assets/world/pacific_islands.json"
generate_if_needed "tools/world/generate_departments.py"     "assets/world/french_departments.json"
generate_if_needed "tools/world/generate_countries.py"       "assets/world/countries.json"
generate_if_needed "tools/world/generate_communes.py"        "assets/world/communes.json"
generate_if_needed "tools/world/generate_american_states.py" "assets/world/american_states.json"
generate_if_needed "tools/world/generate_deserts.py"         "assets/world/deserts.json"
generate_if_needed "tools/world/generate_rivers.py"          "assets/world/rivers.json"
generate_if_needed "tools/world/generate_seas.py"            "assets/world/seas.json"
generate_if_needed "tools/world/generate_mountains.py"        "assets/world/mountains.json"
# History
generate_if_needed "tools/history/generate_kings_of_france.py"       "assets/history/kings_of_france.json"
generate_if_needed "tools/history/generate_american_presidents.py"   "assets/history/american_presidents.json"
generate_if_needed "tools/history/generate_british_monarchy.py"      "assets/history/british_monarchy.json"
generate_if_needed "tools/history/generate_ottoman_empire.py"        "assets/history/ottoman_empire.json"
generate_if_needed "tools/history/generate_chinese_dynasties.py"     "assets/history/chinese_dynasties.json"
generate_if_needed "tools/history/generate_diplomatic_scandals.py"   "assets/history/diplomatic_scandals.json"
# Sport
generate_if_needed "tools/sport/generate_sport_records.py"           "assets/sport/sport_records.json"
generate_if_needed "tools/sport/generate_sport_great_women.py"       "assets/sport/sport_great_women.json"
generate_if_needed "tools/sport/generate_sport_rivalries.py"         "assets/sport/sport_rivalries.json"
generate_if_needed "tools/sport/generate_sport_legendary_events.py"  "assets/sport/sport_legendary_events.json"
generate_if_needed "tools/sport/generate_sport_origins_rules.py"     "assets/sport/sport_origins_rules.json"
# Tech
generate_if_needed "tools/tech/generate_great_inventions.py"        "assets/tech/great_inventions.json"
generate_if_needed "tools/tech/generate_women_inventors.py"         "assets/tech/women_inventors.json"
generate_if_needed "tools/tech/generate_accidental_inventions.py"    "assets/tech/accidental_inventions.json"
generate_if_needed "tools/tech/generate_legendary_inventors.py"      "assets/tech/legendary_inventors.json"
generate_if_needed "tools/tech/generate_everyday_objects.py"         "assets/tech/everyday_objects.json"
generate_if_needed "tools/tech/generate_unsung_inventors.py"         "assets/tech/unsung_inventors.json"
# Space
generate_if_needed "tools/space/generate_exoplanets.py" "assets/space/exoplanets.json"
generate_if_needed "tools/space/generate_stars.py"      "assets/space/stars.json"
generate_if_needed "tools/space/generate_moons.py"      "assets/space/solar_moons.json"
# History battles
generate_if_needed "tools/history/generate_battles.py" "assets/history/battles.json"
# Science
generate_if_needed "tools/science/generate_dinosaurs.py"         "assets/science/dinosaurs.json"
generate_if_needed "tools/science/generate_chemical_elements.py" "assets/science/chemical_elements.json"
generate_if_needed "tools/science/generate_volcanoes.py"         "assets/science/volcanoes.json"
generate_if_needed "tools/science/generate_insects.py"           "assets/science/insects.json"
generate_if_needed "tools/science/generate_birds.py"             "assets/science/birds.json"
generate_if_needed "tools/science/generate_minerals.py"          "assets/science/minerals.json"
generate_if_needed "tools/science/generate_clouds.py"            "assets/science/clouds.json"
generate_if_needed "tools/science/generate_human_bones.py"       "assets/science/human_bones.json"
# Space missions
generate_if_needed "tools/space/generate_space_missions.py" "assets/space/missions.json"
# Art
generate_if_needed "tools/art/generate_paintings.py"           "assets/art/paintings.json"
generate_if_needed "tools/art/generate_sculptures.py"          "assets/art/sculptures.json"
generate_if_needed "tools/art/generate_architecture.py"        "assets/art/architecture.json"
generate_if_needed "tools/art/generate_famous_artists.py"      "assets/art/famous_artists.json"
generate_if_needed "tools/art/generate_photographers.py"       "assets/art/photographers.json"
generate_if_needed "tools/art/generate_classical_composers.py" "assets/art/classical_composers.json"
generate_if_needed "tools/art/generate_nobel_prize.py"         "assets/art/nobel_prize.json"
# Celebrity
generate_if_needed "tools/celebrity/generate_lgbtqia.py"             "assets/celebrity/lgbtqia.json"
generate_if_needed "tools/celebrity/generate_pioneer_women.py"       "assets/celebrity/pioneer_women.json"
generate_if_needed "tools/celebrity/generate_legendary_athletes.py"  "assets/celebrity/legendary_athletes.json"
# Cinema
generate_if_needed "tools/cinema/generate_classic_cinema.py" "assets/cinema/quotes_classic.json"
generate_if_needed "tools/cinema/generate_80s90s_cinema.py"  "assets/cinema/quotes_80s90s.json"
generate_if_needed "tools/cinema/generate_modern_cinema.py"  "assets/cinema/quotes_modern.json"
generate_if_needed "tools/cinema/generate_horror_cinema.py"  "assets/cinema/horror_films.json"
generate_if_needed "tools/cinema/generate_banned_cinema.py"  "assets/cinema/banned_films.json"
# Music
generate_if_needed "tools/music/generate_music_legend.py"   "assets/music/music_legends.json"
generate_if_needed "tools/music/generate_album.py"          "assets/music/albums.json"
generate_if_needed "tools/music/generate_instrument.py"     "assets/music/instruments.json"
generate_if_needed "tools/music/generate_music_festival.py" "assets/music/music_festivals.json"
generate_if_needed "tools/music/generate_music_award.py"    "assets/music/music_awards.json"
generate_if_needed "tools/music/generate_independent_musician.py" "assets/music/independent_musicians.json"
# Mythology
generate_if_needed "tools/mythology/generate_greek_mythology.py"       "assets/mythology/greek_mythology.json"
generate_if_needed "tools/mythology/generate_norse_mythology.py"       "assets/mythology/norse_mythology.json"
generate_if_needed "tools/mythology/generate_egyptian_mythology.py"    "assets/mythology/egyptian_mythology.json"
generate_if_needed "tools/mythology/generate_mythological_creature.py" "assets/mythology/mythological_creatures.json"
# Health
generate_if_needed "tools/health/generate_medical_anecdote.py"        "assets/health/medical_anecdotes.json"
generate_if_needed "tools/health/generate_rare_disorder.py"           "assets/health/rare_disorders.json"
generate_if_needed "tools/health/generate_common_health_fact.py"      "assets/health/common_health_facts.json"
generate_if_needed "tools/health/generate_common_mental_disorder.py"  "assets/health/common_mental_disorders.json"
generate_if_needed "tools/health/generate_medication.py"              "assets/health/medications.json"
generate_if_needed "tools/health/generate_mental_medication.py"       "assets/health/mental_medications.json"
generate_if_needed "tools/science/generate_species_reproduction.py"   "assets/science/species_reproduction.json"

echo ""
echo "=== Flutter build ==="
flutter build appbundle --release --dart-define-from-file=env.json

echo ""
echo "AAB: build/app/outputs/bundle/release/app-release.aab"
