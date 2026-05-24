-- V3__Add_indexes.sql
-- Indexes for Foreign Keys and frequently used columns

-- ability
CREATE INDEX idx_ability_generation_id_fk ON pokedex.ability (generation_id);

-- type
CREATE INDEX idx_type_generation_id_fk ON pokedex.type (generation_id);

-- move
CREATE INDEX idx_move_type_id_fk ON pokedex.move (type_id);
CREATE INDEX idx_move_generation_id_fk ON pokedex.move (generation_id);

-- machine
CREATE INDEX idx_machine_version_group_fk ON pokedex.machine (version_group);
CREATE INDEX idx_machine_item_id_fk ON pokedex.machine (item_id);
CREATE INDEX idx_machine_move_id_fk ON pokedex.machine (move_id);

-- item
CREATE INDEX idx_item_item_category_id_fk ON pokedex.item (item_category_id);

-- pokemon_ability
CREATE INDEX idx_pokemon_ability_pokemon_id_fk ON pokedex.pokemon_ability (pokemon_id);
CREATE INDEX idx_pokemon_ability_ability_id_fk ON pokedex.pokemon_ability (ability_id);

-- pokemon_move
CREATE INDEX idx_pokemon_move_pokemon_id_fk ON pokedex.pokemon_move (pokemon_id);
CREATE INDEX idx_pokemon_move_move_id_fk ON pokedex.pokemon_move (move_id);

-- pokemon_stat
CREATE INDEX idx_pokemon_stat_pokemon_id_fk ON pokedex.pokemon_stat (pokemon_id);
CREATE INDEX idx_pokemon_stat_stat_id_fk ON pokedex.pokemon_stat (stat_id);

-- pokemon_type
CREATE INDEX idx_pokemon_type_pokemon_id_fk ON pokedex.pokemon_type (pokemon_id);
CREATE INDEX idx_pokemon_type_type_id_fk ON pokedex.pokemon_type (type_id);

-- nature
CREATE INDEX idx_nature_decreased_stat_fk ON pokedex.nature (decreased_stat);
CREATE INDEX idx_nature_increased_stat_fk ON pokedex.nature (increased_stat);

-- type_relation
CREATE INDEX idx_type_relation_attacking_type_fk ON pokedex.type_relation (attacking_type);
CREATE INDEX idx_type_relation_defending_type_fk ON pokedex.type_relation (defending_type);

-- increase_stat_move
CREATE INDEX idx_increase_stat_move_stat_id_fk ON pokedex.increase_stat_move (stat_id);
CREATE INDEX idx_increase_stat_move_move_id_fk ON pokedex.increase_stat_move (move_id);

-- decrease_stat_move
CREATE INDEX idx_decrease_stat_move_stat_id_fk ON pokedex.decrease_stat_move (stat_id);
CREATE INDEX idx_decrease_stat_move_move_id_fk ON pokedex.decrease_stat_move (move_id);

-- region
CREATE INDEX idx_region_main_generation_fk ON pokedex.region (main_generation);

-- location
CREATE INDEX idx_location_region_id_fk ON pokedex.location (region_id);

-- location_area
CREATE INDEX idx_location_area_location_id_fk ON pokedex.location_area (location_id);

-- encounter_condition_value
CREATE INDEX idx_encounter_condition_value_encounter_condition_id_fk ON pokedex.encounter_condition_value (encounter_condition_id);

-- location_area_encounter_method
CREATE INDEX idx_location_area_encounter_method_location_area_id_fk ON pokedex.location_area_encounter_method (location_area_id);
CREATE INDEX idx_location_area_encounter_method_encounter_method_id_fk ON pokedex.location_area_encounter_method (encounter_method_id);

-- pokemon_location_area
CREATE INDEX idx_pokemon_location_area_pokemon_id_fk ON pokedex.pokemon_location_area (pokemon_id);
CREATE INDEX idx_pokemon_location_area_location_area_id_fk ON pokedex.pokemon_location_area (location_area_id);

-- version_group
CREATE INDEX idx_version_group_generation_id_fk ON pokedex.version_group (generation_id);

-- version
CREATE INDEX idx_version_version_group_id_fk ON pokedex.version (version_group_id);

-- version_group_region
CREATE INDEX idx_version_group_region_version_group_id_fk ON pokedex.version_group_region (version_group_id);
CREATE INDEX idx_version_group_region_region_id_fk ON pokedex.version_group_region (region_id);

-- move_learn_method_version_group
CREATE INDEX idx_move_learn_method_version_group_move_learn_method_id_fk ON pokedex.move_learn_method_version_group (move_learn_method_id);
CREATE INDEX idx_move_learn_method_version_group_version_group_id_fk ON pokedex.move_learn_method_version_group (version_group_id);

-- encounter_method_version
CREATE INDEX idx_encounter_method_version_encounter_method_id_fk ON pokedex.encounter_method_version (encounter_method_id);
CREATE INDEX idx_encounter_method_version_version_id_fk ON pokedex.encounter_method_version (version_id);

-- pokemon_held_item
CREATE INDEX idx_pokemon_held_item_pokemon_id_fk ON pokedex.pokemon_held_item (pokemon_id);
CREATE INDEX idx_pokemon_held_item_item_id_fk ON pokedex.pokemon_held_item (item_id);
CREATE INDEX idx_pokemon_held_item_version_id_fk ON pokedex.pokemon_held_item (version_id);

-- ============================================
-- ÍNDICES PARA COLUNAS DE USO FREQUENTE
-- ============================================

-- pokemon
CREATE INDEX idx_pokemon_name ON pokedex.pokemon (name);
CREATE INDEX idx_pokemon_is_default ON pokedex.pokemon (is_default);
CREATE INDEX idx_pokemon_order ON pokedex.pokemon ("order");

-- move
CREATE INDEX idx_move_power ON pokedex.move (power);
CREATE INDEX idx_move_accuracy ON pokedex.move (accuracy);
CREATE INDEX idx_move_pp ON pokedex.move (pp);
CREATE INDEX idx_move_priority ON pokedex.move (priority);
CREATE INDEX idx_move_name ON pokedex.move (name);

-- type
CREATE INDEX idx_type_name ON pokedex.type (name);

-- generation
CREATE INDEX idx_generation_name ON pokedex.generation (name);

-- stat
CREATE INDEX idx_stat_is_battle_only ON pokedex.stat (is_battle_only);
CREATE INDEX idx_stat_game_index ON pokedex.stat (game_index);
CREATE INDEX idx_stat_name ON pokedex.stat (name);

-- nature
CREATE INDEX idx_nature_name ON pokedex.nature (name);

-- region
CREATE INDEX idx_region_name ON pokedex.region (name);

-- location
CREATE INDEX idx_location_name ON pokedex.location (name);

-- location_area
CREATE INDEX idx_location_area_game_index ON pokedex.location_area (game_index);
CREATE INDEX idx_location_area_name ON pokedex.location_area (name);

-- version
CREATE INDEX idx_version_name ON pokedex.version (name);

-- item
CREATE INDEX idx_item_name ON pokedex.item (name);

-- encounter_method
CREATE INDEX idx_encounter_method_order ON pokedex.encounter_method ("order");

-- item_category
CREATE INDEX idx_item_category_name ON pokedex.item_category (name);

-- move_learn_method
CREATE INDEX idx_move_learn_method_name ON pokedex.move_learn_method (name);