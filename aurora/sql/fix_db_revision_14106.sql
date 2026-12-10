-- Aligns wotlkmangos on the core revision 14104 when wotlk-db is ahead (14106, ImmunityFlags).
-- Only run this while src/shared/revision_sql.h still expects 14104.
ALTER TABLE creature_template DROP COLUMN ImmunityFlags;
ALTER TABLE db_version CHANGE COLUMN required_14106_01_mangos_creature_immunity_flags required_14104_01_mangos_spell_threat_mask bit;
