-- V2__Add_url_checks.sql
-- Validate URLs or NULL on sprites/cries fields

-- Front Default
ALTER TABLE pokedex.pokemon
ADD CONSTRAINT chk_front_default_url
CHECK (front_default IS NULL OR front_default ~ '^https?://.*$');

-- Front Shiny
ALTER TABLE pokedex.pokemon
ADD CONSTRAINT chk_front_shiny_url
CHECK (front_shiny IS NULL OR front_shiny ~ '^https?://.*$');

-- Front Female
ALTER TABLE pokedex.pokemon
ADD CONSTRAINT chk_front_female_url
CHECK (front_female IS NULL OR front_female ~ '^https?://.*$');

-- Front Shiny Female
ALTER TABLE pokedex.pokemon
ADD CONSTRAINT chk_front_shiny_female_url
CHECK (front_shiny_female IS NULL OR front_shiny_female ~ '^https?://.*$');

-- Back Default
ALTER TABLE pokedex.pokemon
ADD CONSTRAINT chk_back_default_url
CHECK (back_default IS NULL OR back_default ~ '^https?://.*$');

-- Back Shiny
ALTER TABLE pokedex.pokemon
ADD CONSTRAINT chk_back_shiny_url
CHECK (back_shiny IS NULL OR back_shiny ~ '^https?://.*$');

-- Back Female
ALTER TABLE pokedex.pokemon
ADD CONSTRAINT chk_back_female_url
CHECK (back_female IS NULL OR back_female ~ '^https?://.*$');

-- Back Shiny Female
ALTER TABLE pokedex.pokemon
ADD CONSTRAINT chk_back_shiny_female_url
CHECK (back_shiny_female IS NULL OR back_shiny_female ~ '^https?://.*$');

-- Latest Cry (áudio)
ALTER TABLE pokedex.pokemon
ADD CONSTRAINT chk_latest_cry_url
CHECK (latest_cry IS NULL OR latest_cry ~ '^https?://.*$');