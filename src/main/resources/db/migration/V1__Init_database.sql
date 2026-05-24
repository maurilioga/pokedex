-- ** Diff code generated with pgModeler (PostgreSQL Database Modeler)
-- ** pgModeler version: 1.2.2
-- ** Diff date: 2026-05-19 22:32:36
-- ** Source model: new_database
-- ** Database: pokedex
-- ** PostgreSQL version: 18.0

-- ** [ Diff summary ]
-- ** Dropped objects: 0
-- ** Created objects: 79
-- ** Changed objects: 0

SET search_path=public,pg_catalog,pokedex;
-- ddl-end --


-- ** [ Created objects ]

-- object: pokedex | type: SCHEMA --
-- DROP SCHEMA IF EXISTS pokedex CASCADE;
CREATE SCHEMA pokedex;
-- ddl-end --
ALTER SCHEMA pokedex OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.pokemon | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.pokemon CASCADE;
CREATE TABLE pokedex.pokemon (
	id serial NOT NULL,
	name text NOT NULL,
	base_experience integer,
	height integer,
	weight integer,
	is_default boolean DEFAULT false,
	"order" integer,
	front_default text,
	front_shiny text,
	front_female text,
	front_shiny_female text,
	back_default text,
	back_shiny text,
	back_female text,
	back_shiny_female text,
	latest_cry text,
	legacy_cry smallint,
	CONSTRAINT tb_pokemon_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.pokemon OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.ability | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.ability CASCADE;
CREATE TABLE pokedex.ability (
	id bigserial NOT NULL,
	name text NOT NULL,
	is_main_series boolean DEFAULT false,
	generation_id bigint NOT NULL,
	CONSTRAINT tb_ability_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.ability OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.type | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.type CASCADE;
CREATE TABLE pokedex.type (
	id bigserial NOT NULL,
	name text NOT NULL,
	damage_class text NOT NULL,
	generation_id bigint NOT NULL,
	CONSTRAINT type_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.type OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.move | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.move CASCADE;
CREATE TABLE pokedex.move (
	id bigserial NOT NULL,
	name text NOT NULL,
	accuracy integer,
	effect_chance integer,
	pp integer,
	priority smallint,
	power integer NOT NULL DEFAULT 0,
	damage_class text NOT NULL,
	target text NOT NULL,
	type_id bigint NOT NULL,
	generation_id bigint NOT NULL,
	CONSTRAINT tb_move_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.move OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.stat | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.stat CASCADE;
CREATE TABLE pokedex.stat (
	id bigserial NOT NULL,
	name text NOT NULL,
	game_index integer,
	is_battle_only boolean NOT NULL DEFAULT false,
	damage_class text NOT NULL,
	CONSTRAINT tb_stat_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.stat OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.generation | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.generation CASCADE;
CREATE TABLE pokedex.generation (
	id bigserial NOT NULL,
	name text NOT NULL,
	CONSTRAINT tb_generation_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.generation OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.machine | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.machine CASCADE;
CREATE TABLE pokedex.machine (
	id bigserial NOT NULL,
	version_group bigint NOT NULL,
	item_id bigint NOT NULL,
	move_id bigint NOT NULL,
	CONSTRAINT tb_machine_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.machine OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.item | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.item CASCADE;
CREATE TABLE pokedex.item (
	id bigserial NOT NULL,
	name text NOT NULL,
	cost integer,
	fling_power integer,
	sprite text,
	item_category_id bigint NOT NULL,
	CONSTRAINT tb_item_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.item OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.pokemon_ability | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.pokemon_ability CASCADE;
CREATE TABLE pokedex.pokemon_ability (
	id bigserial NOT NULL,
	is_hidden boolean NOT NULL DEFAULT false,
	slot integer,
	pokemon_id bigint NOT NULL,
	ability_id bigint NOT NULL,
	CONSTRAINT pokemon_ability_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.pokemon_ability OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.pokemon_move | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.pokemon_move CASCADE;
CREATE TABLE pokedex.pokemon_move (
	id bigserial NOT NULL,
	pokemon_id bigint NOT NULL,
	move_id bigint NOT NULL,
	CONSTRAINT pokemon_move_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.pokemon_move OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.pokemon_stat | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.pokemon_stat CASCADE;
CREATE TABLE pokedex.pokemon_stat (
	id bigserial NOT NULL,
	effort integer,
	base_stat integer,
	pokemon_id bigint NOT NULL,
	stat_id bigint NOT NULL,
	CONSTRAINT pokemon_stat_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.pokemon_stat OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.pokemon_type | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.pokemon_type CASCADE;
CREATE TABLE pokedex.pokemon_type (
	id bigserial NOT NULL,
	slot integer,
	pokemon_id bigint NOT NULL,
	type_id bigint NOT NULL,
	CONSTRAINT pokemon_type_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.pokemon_type OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.damage_class | type: TYPE --
-- DROP TYPE IF EXISTS pokedex.damage_class CASCADE;
CREATE TYPE pokedex.damage_class AS
ENUM ('PHYSICAL','SPECIAL','STATUS');
-- ddl-end --
ALTER TYPE pokedex.damage_class OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.target | type: TYPE --
-- DROP TYPE IF EXISTS pokedex.target CASCADE;
CREATE TYPE pokedex.target AS
ENUM ('SPECIFIC_MOVE','SELECTED_POKEMON_ME_FIRST','ALLY','USERS_FIELD','USER_OR_ALLY','OPPONENTS_FIELD','USER','RANDOM_OPPONENT','ALL_OTHER_POKEMON','SELECTED_POKEMON','ALL_OPPONENTS','ENTIRE_FIELD','USER_AND_ALLIES','ALL_POKEMON','ALL_ALLIES','FAINTING_POKEMON');
-- ddl-end --
ALTER TYPE pokedex.target OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.nature | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.nature CASCADE;
CREATE TABLE pokedex.nature (
	id bigserial NOT NULL,
	name text NOT NULL,
	decreased_stat bigint NOT NULL,
	increased_stat bigint NOT NULL,
	CONSTRAINT nature_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.nature OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.type_relation | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.type_relation CASCADE;
CREATE TABLE pokedex.type_relation (
	id bigserial NOT NULL,
	multiplier text NOT NULL,
	attacking_type bigint NOT NULL,
	defending_type bigint NOT NULL,
	CONSTRAINT type_relation_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.type_relation OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.damage_multiplier | type: TYPE --
-- DROP TYPE IF EXISTS pokedex.damage_multiplier CASCADE;
CREATE TYPE pokedex.damage_multiplier AS
ENUM ('0x','0.5x','2x','1x');
-- ddl-end --
ALTER TYPE pokedex.damage_multiplier OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.increase_stat_move | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.increase_stat_move CASCADE;
CREATE TABLE pokedex.increase_stat_move (
	id bigserial NOT NULL,
	change smallint NOT NULL DEFAULT 0,
	stat_id bigint NOT NULL,
	move_id bigint NOT NULL,
	CONSTRAINT increase_stat_move_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.increase_stat_move OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.decrease_stat_move | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.decrease_stat_move CASCADE;
CREATE TABLE pokedex.decrease_stat_move (
	id bigserial NOT NULL,
	change smallint NOT NULL DEFAULT 0,
	stat_id bigint NOT NULL,
	move_id bigint NOT NULL,
	CONSTRAINT decrease_stat_move_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.decrease_stat_move OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.region | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.region CASCADE;
CREATE TABLE pokedex.region (
	id bigserial NOT NULL,
	name text NOT NULL,
	main_generation bigint NOT NULL,
	CONSTRAINT region_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.region OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.location | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.location CASCADE;
CREATE TABLE pokedex.location (
	id bigserial NOT NULL,
	name text NOT NULL,
	region_id bigint NOT NULL,
	CONSTRAINT location_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.location OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.location_area | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.location_area CASCADE;
CREATE TABLE pokedex.location_area (
	id bigserial NOT NULL,
	name text NOT NULL,
	game_index integer,
	location_id bigint NOT NULL,
	CONSTRAINT location_area_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.location_area OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.encounter_method | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.encounter_method CASCADE;
CREATE TABLE pokedex.encounter_method (
	id bigserial NOT NULL,
	name text NOT NULL,
	"order" integer,
	CONSTRAINT encounter_methods_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.encounter_method OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.encounter_condition | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.encounter_condition CASCADE;
CREATE TABLE pokedex.encounter_condition (
	id bigserial NOT NULL,
	name text NOT NULL,
	CONSTRAINT encounter_condition_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.encounter_condition OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.encounter_condition_value | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.encounter_condition_value CASCADE;
CREATE TABLE pokedex.encounter_condition_value (
	id bigserial NOT NULL,
	name text NOT NULL,
	encounter_condition_id bigint NOT NULL,
	CONSTRAINT encounter_condition_value_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.encounter_condition_value OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.location_area_encounter_method | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.location_area_encounter_method CASCADE;
CREATE TABLE pokedex.location_area_encounter_method (
	id bigserial NOT NULL,
	location_area_id bigint NOT NULL,
	encounter_method_id bigint NOT NULL,
	CONSTRAINT location_area_encounter_method_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.location_area_encounter_method OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.pokemon_location_area | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.pokemon_location_area CASCADE;
CREATE TABLE pokedex.pokemon_location_area (
	id bigserial NOT NULL,
	pokemon_id bigint NOT NULL,
	location_area_id bigint NOT NULL,
	CONSTRAINT pokemon_location_area_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.pokemon_location_area OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.version_group | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.version_group CASCADE;
CREATE TABLE pokedex.version_group (
	id bigserial NOT NULL,
	name text NOT NULL,
	"order" integer,
	generation_id bigint NOT NULL,
	CONSTRAINT version_group_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.version_group OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.version | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.version CASCADE;
CREATE TABLE pokedex.version (
	id bigserial NOT NULL,
	name text NOT NULL,
	version_group_id bigint NOT NULL,
	CONSTRAINT version_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.version OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.version_group_region | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.version_group_region CASCADE;
CREATE TABLE pokedex.version_group_region (
	id bigserial NOT NULL,
	version_group_id bigint NOT NULL,
	region_id bigint NOT NULL,
	CONSTRAINT version_group_region_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.version_group_region OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.move_learn_method | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.move_learn_method CASCADE;
CREATE TABLE pokedex.move_learn_method (
	id bigserial NOT NULL,
	name text NOT NULL,
	CONSTRAINT move_learn_method_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.move_learn_method OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.move_learn_method_version_group | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.move_learn_method_version_group CASCADE;
CREATE TABLE pokedex.move_learn_method_version_group (
	id bigserial NOT NULL,
	move_learn_method_id bigint NOT NULL,
	version_group_id bigint NOT NULL,
	CONSTRAINT move_learn_method_version_group_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.move_learn_method_version_group OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.encounter_method_version | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.encounter_method_version CASCADE;
CREATE TABLE pokedex.encounter_method_version (
	id bigserial NOT NULL,
	rate integer,
	encounter_method_id bigint NOT NULL,
	version_id bigint NOT NULL,
	CONSTRAINT encounter_method_version_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.encounter_method_version OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.item_category | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.item_category CASCADE;
CREATE TABLE pokedex.item_category (
	id bigserial NOT NULL,
	name text NOT NULL,
	CONSTRAINT item_category_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.item_category OWNER TO pokedex_app;
-- ddl-end --

-- object: pokedex.pokemon_held_item | type: TABLE --
-- DROP TABLE IF EXISTS pokedex.pokemon_held_item CASCADE;
CREATE TABLE pokedex.pokemon_held_item (
	id bigserial NOT NULL,
	rarity integer,
	pokemon_id bigint NOT NULL,
	item_id bigint NOT NULL,
	version_id bigint NOT NULL,
	CONSTRAINT pokemon_held_item_pk PRIMARY KEY (id)
);
-- ddl-end --
ALTER TABLE pokedex.pokemon_held_item OWNER TO pokedex_app;
-- ddl-end --



-- ** [ Created foreign keys ]

-- object: ability_generation_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.ability DROP CONSTRAINT IF EXISTS ability_generation_fk CASCADE;
ALTER TABLE pokedex.ability ADD CONSTRAINT ability_generation_fk FOREIGN KEY (generation_id)
REFERENCES pokedex.generation (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: type_generation_pk | type: CONSTRAINT --
-- ALTER TABLE pokedex.type DROP CONSTRAINT IF EXISTS type_generation_pk CASCADE;
ALTER TABLE pokedex.type ADD CONSTRAINT type_generation_pk FOREIGN KEY (generation_id)
REFERENCES pokedex.generation (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: move_type_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.move DROP CONSTRAINT IF EXISTS move_type_fk CASCADE;
ALTER TABLE pokedex.move ADD CONSTRAINT move_type_fk FOREIGN KEY (type_id)
REFERENCES pokedex.type (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: move_generation_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.move DROP CONSTRAINT IF EXISTS move_generation_fk CASCADE;
ALTER TABLE pokedex.move ADD CONSTRAINT move_generation_fk FOREIGN KEY (generation_id)
REFERENCES pokedex.generation (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: machine_version_group_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.machine DROP CONSTRAINT IF EXISTS machine_version_group_fk CASCADE;
ALTER TABLE pokedex.machine ADD CONSTRAINT machine_version_group_fk FOREIGN KEY (version_group)
REFERENCES pokedex.version_group (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: machine_item_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.machine DROP CONSTRAINT IF EXISTS machine_item_fk CASCADE;
ALTER TABLE pokedex.machine ADD CONSTRAINT machine_item_fk FOREIGN KEY (item_id)
REFERENCES pokedex.item (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: machine_move_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.machine DROP CONSTRAINT IF EXISTS machine_move_fk CASCADE;
ALTER TABLE pokedex.machine ADD CONSTRAINT machine_move_fk FOREIGN KEY (move_id)
REFERENCES pokedex.move (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: item_item_category_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.item DROP CONSTRAINT IF EXISTS item_item_category_fk CASCADE;
ALTER TABLE pokedex.item ADD CONSTRAINT item_item_category_fk FOREIGN KEY (item_category_id)
REFERENCES pokedex.item_category (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: pokemon_ability_pokemon_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.pokemon_ability DROP CONSTRAINT IF EXISTS pokemon_ability_pokemon_fk CASCADE;
ALTER TABLE pokedex.pokemon_ability ADD CONSTRAINT pokemon_ability_pokemon_fk FOREIGN KEY (pokemon_id)
REFERENCES pokedex.pokemon (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: pokemon_ability_ability_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.pokemon_ability DROP CONSTRAINT IF EXISTS pokemon_ability_ability_fk CASCADE;
ALTER TABLE pokedex.pokemon_ability ADD CONSTRAINT pokemon_ability_ability_fk FOREIGN KEY (ability_id)
REFERENCES pokedex.ability (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: pokemon_move_pokemon_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.pokemon_move DROP CONSTRAINT IF EXISTS pokemon_move_pokemon_fk CASCADE;
ALTER TABLE pokedex.pokemon_move ADD CONSTRAINT pokemon_move_pokemon_fk FOREIGN KEY (pokemon_id)
REFERENCES pokedex.pokemon (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: pokemon_move_move_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.pokemon_move DROP CONSTRAINT IF EXISTS pokemon_move_move_fk CASCADE;
ALTER TABLE pokedex.pokemon_move ADD CONSTRAINT pokemon_move_move_fk FOREIGN KEY (move_id)
REFERENCES pokedex.move (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: pokemon_stat_pokemon_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.pokemon_stat DROP CONSTRAINT IF EXISTS pokemon_stat_pokemon_fk CASCADE;
ALTER TABLE pokedex.pokemon_stat ADD CONSTRAINT pokemon_stat_pokemon_fk FOREIGN KEY (pokemon_id)
REFERENCES pokedex.pokemon (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: pokemon_stat_stat_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.pokemon_stat DROP CONSTRAINT IF EXISTS pokemon_stat_stat_fk CASCADE;
ALTER TABLE pokedex.pokemon_stat ADD CONSTRAINT pokemon_stat_stat_fk FOREIGN KEY (stat_id)
REFERENCES pokedex.stat (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: pokemon_type_pokemon_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.pokemon_type DROP CONSTRAINT IF EXISTS pokemon_type_pokemon_fk CASCADE;
ALTER TABLE pokedex.pokemon_type ADD CONSTRAINT pokemon_type_pokemon_fk FOREIGN KEY (pokemon_id)
REFERENCES pokedex.pokemon (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: pokemon_type_type_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.pokemon_type DROP CONSTRAINT IF EXISTS pokemon_type_type_fk CASCADE;
ALTER TABLE pokedex.pokemon_type ADD CONSTRAINT pokemon_type_type_fk FOREIGN KEY (type_id)
REFERENCES pokedex.type (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: nature_decreased_stat_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.nature DROP CONSTRAINT IF EXISTS nature_decreased_stat_fk CASCADE;
ALTER TABLE pokedex.nature ADD CONSTRAINT nature_decreased_stat_fk FOREIGN KEY (decreased_stat)
REFERENCES pokedex.stat (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: nature_increased_stat_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.nature DROP CONSTRAINT IF EXISTS nature_increased_stat_fk CASCADE;
ALTER TABLE pokedex.nature ADD CONSTRAINT nature_increased_stat_fk FOREIGN KEY (increased_stat)
REFERENCES pokedex.stat (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: type_relation_attacking_type_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.type_relation DROP CONSTRAINT IF EXISTS type_relation_attacking_type_fk CASCADE;
ALTER TABLE pokedex.type_relation ADD CONSTRAINT type_relation_attacking_type_fk FOREIGN KEY (attacking_type)
REFERENCES pokedex.type (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: type_relation_defending_type_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.type_relation DROP CONSTRAINT IF EXISTS type_relation_defending_type_fk CASCADE;
ALTER TABLE pokedex.type_relation ADD CONSTRAINT type_relation_defending_type_fk FOREIGN KEY (defending_type)
REFERENCES pokedex.type (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: increase_stat_move_stat_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.increase_stat_move DROP CONSTRAINT IF EXISTS increase_stat_move_stat_fk CASCADE;
ALTER TABLE pokedex.increase_stat_move ADD CONSTRAINT increase_stat_move_stat_fk FOREIGN KEY (stat_id)
REFERENCES pokedex.stat (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: increase_stat_move_move_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.increase_stat_move DROP CONSTRAINT IF EXISTS increase_stat_move_move_fk CASCADE;
ALTER TABLE pokedex.increase_stat_move ADD CONSTRAINT increase_stat_move_move_fk FOREIGN KEY (move_id)
REFERENCES pokedex.move (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: decrease_stat_move_stat_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.decrease_stat_move DROP CONSTRAINT IF EXISTS decrease_stat_move_stat_fk CASCADE;
ALTER TABLE pokedex.decrease_stat_move ADD CONSTRAINT decrease_stat_move_stat_fk FOREIGN KEY (stat_id)
REFERENCES pokedex.stat (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: decrease_stat_move_move_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.decrease_stat_move DROP CONSTRAINT IF EXISTS decrease_stat_move_move_fk CASCADE;
ALTER TABLE pokedex.decrease_stat_move ADD CONSTRAINT decrease_stat_move_move_fk FOREIGN KEY (move_id)
REFERENCES pokedex.move (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: region_generation_pk | type: CONSTRAINT --
-- ALTER TABLE pokedex.region DROP CONSTRAINT IF EXISTS region_generation_pk CASCADE;
ALTER TABLE pokedex.region ADD CONSTRAINT region_generation_pk FOREIGN KEY (main_generation)
REFERENCES pokedex.generation (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: location_region_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.location DROP CONSTRAINT IF EXISTS location_region_fk CASCADE;
ALTER TABLE pokedex.location ADD CONSTRAINT location_region_fk FOREIGN KEY (region_id)
REFERENCES pokedex.region (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: location_area_location_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.location_area DROP CONSTRAINT IF EXISTS location_area_location_fk CASCADE;
ALTER TABLE pokedex.location_area ADD CONSTRAINT location_area_location_fk FOREIGN KEY (location_id)
REFERENCES pokedex.location (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: encounter_condition_value_encounter_condition_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.encounter_condition_value DROP CONSTRAINT IF EXISTS encounter_condition_value_encounter_condition_fk CASCADE;
ALTER TABLE pokedex.encounter_condition_value ADD CONSTRAINT encounter_condition_value_encounter_condition_fk FOREIGN KEY (encounter_condition_id)
REFERENCES pokedex.encounter_condition (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: location_area_encounter_method_location_area_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.location_area_encounter_method DROP CONSTRAINT IF EXISTS location_area_encounter_method_location_area_fk CASCADE;
ALTER TABLE pokedex.location_area_encounter_method ADD CONSTRAINT location_area_encounter_method_location_area_fk FOREIGN KEY (location_area_id)
REFERENCES pokedex.location_area (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: location_area_encounter_method_encounter_method_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.location_area_encounter_method DROP CONSTRAINT IF EXISTS location_area_encounter_method_encounter_method_fk CASCADE;
ALTER TABLE pokedex.location_area_encounter_method ADD CONSTRAINT location_area_encounter_method_encounter_method_fk FOREIGN KEY (encounter_method_id)
REFERENCES pokedex.encounter_method (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: pokemon_location_area_pokemon_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.pokemon_location_area DROP CONSTRAINT IF EXISTS pokemon_location_area_pokemon_fk CASCADE;
ALTER TABLE pokedex.pokemon_location_area ADD CONSTRAINT pokemon_location_area_pokemon_fk FOREIGN KEY (pokemon_id)
REFERENCES pokedex.pokemon (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: pokemon_location_area_location_area_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.pokemon_location_area DROP CONSTRAINT IF EXISTS pokemon_location_area_location_area_fk CASCADE;
ALTER TABLE pokedex.pokemon_location_area ADD CONSTRAINT pokemon_location_area_location_area_fk FOREIGN KEY (location_area_id)
REFERENCES pokedex.location_area (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: version_group_generation_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.version_group DROP CONSTRAINT IF EXISTS version_group_generation_fk CASCADE;
ALTER TABLE pokedex.version_group ADD CONSTRAINT version_group_generation_fk FOREIGN KEY (generation_id)
REFERENCES pokedex.generation (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: version_version_group_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.version DROP CONSTRAINT IF EXISTS version_version_group_fk CASCADE;
ALTER TABLE pokedex.version ADD CONSTRAINT version_version_group_fk FOREIGN KEY (version_group_id)
REFERENCES pokedex.version_group (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: version_group_region_version_group_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.version_group_region DROP CONSTRAINT IF EXISTS version_group_region_version_group_fk CASCADE;
ALTER TABLE pokedex.version_group_region ADD CONSTRAINT version_group_region_version_group_fk FOREIGN KEY (version_group_id)
REFERENCES pokedex.version_group (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: version_group_region_region_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.version_group_region DROP CONSTRAINT IF EXISTS version_group_region_region_fk CASCADE;
ALTER TABLE pokedex.version_group_region ADD CONSTRAINT version_group_region_region_fk FOREIGN KEY (region_id)
REFERENCES pokedex.region (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: move_learn_method_version_group_move_learn_method_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.move_learn_method_version_group DROP CONSTRAINT IF EXISTS move_learn_method_version_group_move_learn_method_fk CASCADE;
ALTER TABLE pokedex.move_learn_method_version_group ADD CONSTRAINT move_learn_method_version_group_move_learn_method_fk FOREIGN KEY (move_learn_method_id)
REFERENCES pokedex.move_learn_method (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: move_learn_method_version_group_version_group_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.move_learn_method_version_group DROP CONSTRAINT IF EXISTS move_learn_method_version_group_version_group_fk CASCADE;
ALTER TABLE pokedex.move_learn_method_version_group ADD CONSTRAINT move_learn_method_version_group_version_group_fk FOREIGN KEY (version_group_id)
REFERENCES pokedex.version_group (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: encounter_method_version_encounter_method_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.encounter_method_version DROP CONSTRAINT IF EXISTS encounter_method_version_encounter_method_fk CASCADE;
ALTER TABLE pokedex.encounter_method_version ADD CONSTRAINT encounter_method_version_encounter_method_fk FOREIGN KEY (encounter_method_id)
REFERENCES pokedex.encounter_method (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: encounter_method_version_version_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.encounter_method_version DROP CONSTRAINT IF EXISTS encounter_method_version_version_fk CASCADE;
ALTER TABLE pokedex.encounter_method_version ADD CONSTRAINT encounter_method_version_version_fk FOREIGN KEY (version_id)
REFERENCES pokedex.version (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: pokemon_held_item_pokemon_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.pokemon_held_item DROP CONSTRAINT IF EXISTS pokemon_held_item_pokemon_fk CASCADE;
ALTER TABLE pokedex.pokemon_held_item ADD CONSTRAINT pokemon_held_item_pokemon_fk FOREIGN KEY (pokemon_id)
REFERENCES pokedex.pokemon (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: pokemon_held_item_item_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.pokemon_held_item DROP CONSTRAINT IF EXISTS pokemon_held_item_item_fk CASCADE;
ALTER TABLE pokedex.pokemon_held_item ADD CONSTRAINT pokemon_held_item_item_fk FOREIGN KEY (item_id)
REFERENCES pokedex.item (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

-- object: pokemon_held_item_version_fk | type: CONSTRAINT --
-- ALTER TABLE pokedex.pokemon_held_item DROP CONSTRAINT IF EXISTS pokemon_held_item_version_fk CASCADE;
ALTER TABLE pokedex.pokemon_held_item ADD CONSTRAINT pokemon_held_item_version_fk FOREIGN KEY (version_id)
REFERENCES pokedex.version (id) MATCH SIMPLE
ON DELETE NO ACTION ON UPDATE NO ACTION;
-- ddl-end --

