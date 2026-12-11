-- =====================================================================
-- merge_realmd.sql
-- Builds one shared login database `realmd` for the three servers:
--   realm 1 = Vanilla (classic*), realm 2 = TBC (tbc*), realm 3 = WotLK (wotlk*)
--
-- * wotlkrealmd is copied as the base (accounts, bans, antispam, ...).
-- * Accounts that only exist in classicrealmd / tbcrealmd are added.
-- * Accounts are matched by username. When the same username exists in
--   several DBs, the WotLK row (password, gmlevel) is kept, then TBC, then Classic.
-- * classiccharacters / tbccharacters are remapped to the new account ids.
-- * classicrealmd, tbcrealmd and wotlkrealmd are NOT modified (rollback =
--   point the .conf files back to them).
--
-- Fails on purpose if a database named `realmd` already exists.
-- =====================================================================

SET NAMES utf8;
SET SESSION sql_mode = '';

CREATE DATABASE realmd DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;

-- ---------------------------------------------------------------------
-- 1. Copy wotlkrealmd (structure + data)
-- ---------------------------------------------------------------------
CREATE TABLE realmd.realmd_db_version            LIKE wotlkrealmd.realmd_db_version;
CREATE TABLE realmd.account                      LIKE wotlkrealmd.account;
CREATE TABLE realmd.account_banned               LIKE wotlkrealmd.account_banned;
CREATE TABLE realmd.account_logons               LIKE wotlkrealmd.account_logons;
CREATE TABLE realmd.account_raf                  LIKE wotlkrealmd.account_raf;
CREATE TABLE realmd.ip_banned                    LIKE wotlkrealmd.ip_banned;
CREATE TABLE realmd.realmcharacters              LIKE wotlkrealmd.realmcharacters;
CREATE TABLE realmd.realmlist                    LIKE wotlkrealmd.realmlist;
CREATE TABLE realmd.uptime                       LIKE wotlkrealmd.uptime;
CREATE TABLE realmd.system_fingerprint_usage     LIKE wotlkrealmd.system_fingerprint_usage;
CREATE TABLE realmd.antispam_replacement         LIKE wotlkrealmd.antispam_replacement;
CREATE TABLE realmd.antispam_unicode_replacement LIKE wotlkrealmd.antispam_unicode_replacement;
CREATE TABLE realmd.antispam_blacklist           LIKE wotlkrealmd.antispam_blacklist;

INSERT INTO realmd.realmd_db_version            SELECT * FROM wotlkrealmd.realmd_db_version;
INSERT INTO realmd.account                      SELECT * FROM wotlkrealmd.account;
INSERT INTO realmd.account_banned               SELECT * FROM wotlkrealmd.account_banned;
INSERT INTO realmd.account_logons               SELECT * FROM wotlkrealmd.account_logons;
INSERT INTO realmd.account_raf                  SELECT * FROM wotlkrealmd.account_raf;
INSERT INTO realmd.ip_banned                    SELECT * FROM wotlkrealmd.ip_banned;
INSERT INTO realmd.system_fingerprint_usage     SELECT * FROM wotlkrealmd.system_fingerprint_usage;
INSERT INTO realmd.antispam_replacement         SELECT * FROM wotlkrealmd.antispam_replacement;
INSERT INTO realmd.antispam_unicode_replacement SELECT * FROM wotlkrealmd.antispam_unicode_replacement;
INSERT INTO realmd.antispam_blacklist           SELECT * FROM wotlkrealmd.antispam_blacklist;

-- ---------------------------------------------------------------------
-- 2. Version check: each core looks for its own column name
--    (same migration, three names). mangosd/realmd only test that the
--    column exists, so the table holds all three.
-- ---------------------------------------------------------------------
ALTER TABLE realmd.realmd_db_version
  ADD COLUMN required_s2474_01_realmd_joindate_datetime bit(1) DEFAULT NULL,
  ADD COLUMN required_z2820_01_realmd_joindate_datetime bit(1) DEFAULT NULL;
INSERT INTO realmd.realmd_db_version (required_14083_01_realmd_joindate_datetime) SELECT NULL FROM DUAL
  WHERE NOT EXISTS (SELECT 1 FROM realmd.realmd_db_version);

-- ---------------------------------------------------------------------
-- 3. Add accounts that only exist in TBC, then Classic
-- ---------------------------------------------------------------------
INSERT INTO realmd.account
  (username, gmlevel, sessionkey, v, s, email, joindate, lockedIp, failed_logins, locked,
   last_module, module_day, active_realm_id, expansion, mutetime, locale, os, platform, token, flags)
SELECT username, gmlevel, '', v, s, email, joindate, lockedIp, 0, locked,
   last_module, module_day, 0, expansion, mutetime, locale, os, platform, token, flags
FROM tbcrealmd.account t
WHERE NOT EXISTS (SELECT 1 FROM realmd.account r WHERE r.username = t.username);

INSERT INTO realmd.account
  (username, gmlevel, sessionkey, v, s, email, joindate, lockedIp, failed_logins, locked,
   last_module, module_day, active_realm_id, expansion, mutetime, locale, os, platform, token, flags)
SELECT username, gmlevel, '', v, s, email, joindate, lockedIp, 0, locked,
   last_module, module_day, 0, expansion, mutetime, locale, os, platform, token, flags
FROM classicrealmd.account c
WHERE NOT EXISTS (SELECT 1 FROM realmd.account r WHERE r.username = c.username);

-- Every account may play every expansion (each mangosd caps it to its own).
UPDATE realmd.account SET expansion = 2;

-- ---------------------------------------------------------------------
-- 4. Remap characters of TBC and Classic to the new account ids
--    (two passes through a +100000000 offset to avoid key collisions)
-- ---------------------------------------------------------------------
CREATE TABLE realmd.tmp_map_tbc (old_id INT UNSIGNED PRIMARY KEY, new_id INT UNSIGNED NOT NULL);
INSERT INTO realmd.tmp_map_tbc
  SELECT t.id, r.id FROM tbcrealmd.account t JOIN realmd.account r ON r.username = t.username;

CREATE TABLE realmd.tmp_map_classic (old_id INT UNSIGNED PRIMARY KEY, new_id INT UNSIGNED NOT NULL);
INSERT INTO realmd.tmp_map_classic
  SELECT c.id, r.id FROM classicrealmd.account c JOIN realmd.account r ON r.username = c.username;

-- TBC
UPDATE tbccharacters.characters x         JOIN realmd.tmp_map_tbc m ON x.account = m.old_id SET x.account = m.new_id + 100000000 WHERE m.old_id <> m.new_id;
UPDATE tbccharacters.account_data x       JOIN realmd.tmp_map_tbc m ON x.account = m.old_id SET x.account = m.new_id + 100000000 WHERE m.old_id <> m.new_id;
UPDATE tbccharacters.character_tutorial x JOIN realmd.tmp_map_tbc m ON x.account = m.old_id SET x.account = m.new_id + 100000000 WHERE m.old_id <> m.new_id;
UPDATE tbccharacters.characters         SET account = account - 100000000 WHERE account >= 100000000;
UPDATE tbccharacters.account_data       SET account = account - 100000000 WHERE account >= 100000000;
UPDATE tbccharacters.character_tutorial SET account = account - 100000000 WHERE account >= 100000000;

-- Classic
UPDATE classiccharacters.characters x         JOIN realmd.tmp_map_classic m ON x.account = m.old_id SET x.account = m.new_id + 100000000 WHERE m.old_id <> m.new_id;
UPDATE classiccharacters.account_data x       JOIN realmd.tmp_map_classic m ON x.account = m.old_id SET x.account = m.new_id + 100000000 WHERE m.old_id <> m.new_id;
UPDATE classiccharacters.character_tutorial x JOIN realmd.tmp_map_classic m ON x.account = m.old_id SET x.account = m.new_id + 100000000 WHERE m.old_id <> m.new_id;
UPDATE classiccharacters.characters         SET account = account - 100000000 WHERE account >= 100000000;
UPDATE classiccharacters.account_data       SET account = account - 100000000 WHERE account >= 100000000;
UPDATE classiccharacters.character_tutorial SET account = account - 100000000 WHERE account >= 100000000;

SELECT 'TBC' AS realm, old_id, new_id FROM realmd.tmp_map_tbc WHERE old_id <> new_id
UNION ALL
SELECT 'Classic', old_id, new_id FROM realmd.tmp_map_classic WHERE old_id <> new_id;

DROP TABLE realmd.tmp_map_tbc;
DROP TABLE realmd.tmp_map_classic;

-- ---------------------------------------------------------------------
-- 5. Realm list (keeps icon / timezone of the current WotLK realm)
-- ---------------------------------------------------------------------
SELECT icon, timezone INTO @icon, @tz FROM wotlkrealmd.realmlist ORDER BY id LIMIT 1;

INSERT INTO realmd.realmlist
  (id, name, address, port, icon, realmflags, timezone, allowedSecurityLevel, population, realmbuilds)
VALUES
  (1, 'Vanilla 1.12.1', '127.0.0.1', 8085, IFNULL(@icon,1), 2, IFNULL(@tz,1), 0, 0, '5875 6005 6141'),
  (2, 'TBC 2.4.3',      '127.0.0.1', 8086, IFNULL(@icon,1), 2, IFNULL(@tz,1), 0, 0, '8606'),
  (3, 'WotLK 3.3.5a',   '127.0.0.1', 8087, IFNULL(@icon,1), 2, IFNULL(@tz,1), 0, 0, '12340');

-- ---------------------------------------------------------------------
-- 6. Character counts per realm and account
-- ---------------------------------------------------------------------
INSERT INTO realmd.realmcharacters (realmid, acctid, numchars)
  SELECT 1, a.id, (SELECT COUNT(*) FROM classiccharacters.characters c WHERE c.account = a.id) FROM realmd.account a;
INSERT INTO realmd.realmcharacters (realmid, acctid, numchars)
  SELECT 2, a.id, (SELECT COUNT(*) FROM tbccharacters.characters c WHERE c.account = a.id) FROM realmd.account a;
INSERT INTO realmd.realmcharacters (realmid, acctid, numchars)
  SELECT 3, a.id, (SELECT COUNT(*) FROM wotlkcharacters.characters c WHERE c.account = a.id) FROM realmd.account a;

-- mangos user: same rights as on the old login DBs (only for hosts where it already exists)
SET @g = IF(EXISTS (SELECT 1 FROM mysql.user WHERE User='mangos' AND Host='localhost'),
            'GRANT ALL PRIVILEGES ON realmd.* TO ''mangos''@''localhost''', 'DO 0');
PREPARE st FROM @g; EXECUTE st; DEALLOCATE PREPARE st;
SET @g = IF(EXISTS (SELECT 1 FROM mysql.user WHERE User='mangos' AND Host='%'),
            'GRANT ALL PRIVILEGES ON realmd.* TO ''mangos''@''%''', 'DO 0');
PREPARE st FROM @g; EXECUTE st; DEALLOCATE PREPARE st;
SET @g = IF(EXISTS (SELECT 1 FROM mysql.user WHERE User='mangos' AND Host='127.0.0.1'),
            'GRANT ALL PRIVILEGES ON realmd.* TO ''mangos''@''127.0.0.1''', 'DO 0');
PREPARE st FROM @g; EXECUTE st; DEALLOCATE PREPARE st;

SELECT r.id, r.name, r.port, r.realmbuilds,
       (SELECT SUM(numchars) FROM realmd.realmcharacters c WHERE c.realmid = r.id) AS characters
FROM realmd.realmlist r ORDER BY r.id;
SELECT id, username, gmlevel, expansion FROM realmd.account ORDER BY id;
