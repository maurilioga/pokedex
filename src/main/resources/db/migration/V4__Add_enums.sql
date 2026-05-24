-- ** Diff code generated with pgModeler (PostgreSQL Database Modeler)
-- ** pgModeler version: 1.2.2
-- ** Diff date: 2026-05-19 22:40:54
-- ** Source model: pokedex
-- ** Database: pokedex
-- ** PostgreSQL version: 18.0

-- ** [ Diff summary ]
-- ** Dropped objects: 0
-- ** Created objects: 0
-- ** Changed objects: 5

SET search_path=public,pg_catalog,pokedex;
-- ddl-end --


-- ** [ Changed objects ]

ALTER TABLE pokedex.type ALTER COLUMN damage_class TYPE pokedex.damage_class USING damage_class::damage_class;
-- ddl-end --
ALTER TABLE pokedex.move ALTER COLUMN damage_class TYPE pokedex.damage_class USING damage_class::damage_class;
-- ddl-end --
ALTER TABLE pokedex.move ALTER COLUMN target TYPE pokedex.target USING target::target;
-- ddl-end --
ALTER TABLE pokedex.stat ALTER COLUMN damage_class TYPE pokedex.damage_class USING damage_class::damage_class;
-- ddl-end --
ALTER TABLE pokedex.type_relation ALTER COLUMN multiplier TYPE pokedex.damage_multiplier USING multiplier::damage_multiplier;
-- ddl-end --
