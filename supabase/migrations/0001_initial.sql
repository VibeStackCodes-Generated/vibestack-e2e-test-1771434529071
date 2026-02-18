CREATE TYPE recipe_difficulty AS ENUM ('easy', 'medium', 'hard');

CREATE OR REPLACE FUNCTION update_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = ''
AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$;

CREATE TABLE IF NOT EXISTS "recipes" (
  "id" UUID NOT NULL DEFAULT gen_random_uuid(),
  "created_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
  "updated_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
  "title" TEXT NOT NULL,
  "slug" TEXT NOT NULL,
  "description" TEXT,
  "image_url" TEXT,
  "prep_time_minutes" INTEGER,
  "cook_time_minutes" INTEGER,
  "servings" INTEGER,
  "difficulty" TEXT NOT NULL DEFAULT 'easy',
  "source_name" TEXT,
  "source_url" TEXT,
  "is_published" BOOLEAN NOT NULL DEFAULT true
);

CREATE TRIGGER trg_recipes_updated_at BEFORE UPDATE ON "recipes" FOR EACH ROW EXECUTE FUNCTION update_updated_at();

CREATE TABLE IF NOT EXISTS "recipe_steps" (
  "id" UUID NOT NULL DEFAULT gen_random_uuid(),
  "created_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
  "updated_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
  "recipe_id" UUID NOT NULL,
  "step_number" INTEGER NOT NULL,
  "instruction" TEXT NOT NULL
);

CREATE TRIGGER trg_recipe_steps_updated_at BEFORE UPDATE ON "recipe_steps" FOR EACH ROW EXECUTE FUNCTION update_updated_at();

CREATE TABLE IF NOT EXISTS "recipe_ingredients" (
  "id" UUID NOT NULL DEFAULT gen_random_uuid(),
  "created_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
  "updated_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
  "recipe_id" UUID NOT NULL,
  "position" INTEGER NOT NULL DEFAULT 1,
  "ingredient_name" TEXT NOT NULL,
  "quantity" TEXT,
  "unit" TEXT,
  "notes" TEXT
);

CREATE TRIGGER trg_recipe_ingredients_updated_at BEFORE UPDATE ON "recipe_ingredients" FOR EACH ROW EXECUTE FUNCTION update_updated_at();

CREATE TABLE IF NOT EXISTS "tags" (
  "id" UUID NOT NULL DEFAULT gen_random_uuid(),
  "created_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
  "updated_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
  "name" TEXT NOT NULL,
  "slug" TEXT NOT NULL
);

CREATE TRIGGER trg_tags_updated_at BEFORE UPDATE ON "tags" FOR EACH ROW EXECUTE FUNCTION update_updated_at();

CREATE TABLE IF NOT EXISTS "recipe_tags" (
  "id" UUID NOT NULL DEFAULT gen_random_uuid(),
  "created_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
  "updated_at" TIMESTAMPTZ NOT NULL DEFAULT now(),
  "recipe_id" UUID NOT NULL,
  "tag_id" UUID NOT NULL
);

CREATE TRIGGER trg_recipe_tags_updated_at BEFORE UPDATE ON "recipe_tags" FOR EACH ROW EXECUTE FUNCTION update_updated_at();