-- Add a normalized, case-insensitive unique key for team names.
--
-- Use ADD COLUMN rather than a table rebuild so this works on both the
-- production schema (which has Team.alias) and a fresh migration-built schema.
-- Team.alias (the Docker/subdomain key) is left untouched.
ALTER TABLE "Team" ADD COLUMN "nameKey" TEXT NOT NULL DEFAULT '';

UPDATE "Team" SET "nameKey" = lower(trim("name"));

CREATE UNIQUE INDEX "Team_nameKey_key" ON "Team"("nameKey");
