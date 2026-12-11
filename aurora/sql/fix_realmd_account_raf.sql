-- Adds the account_raf table (Recruit-A-Friend) missing from the shared realmd
-- created by merge_realmd.sql before this fix.
CREATE TABLE IF NOT EXISTS realmd.account_raf LIKE wotlkrealmd.account_raf;
INSERT IGNORE INTO realmd.account_raf SELECT * FROM wotlkrealmd.account_raf;
SELECT COUNT(*) AS account_raf_rows FROM realmd.account_raf;
