-- Import French (frFR) translations from AzerothCore locale tables (database ac_locales)
-- into wotlkmangos (WotLK). Only entries that exist in wotlkmangos are copied, and
-- French text already present in wotlkmangos is never overwritten.
SET NAMES utf8mb4;
-- Non-strict mode: the rare 4-byte characters that the utf8 tables cannot store become '?' instead of aborting.
SET SESSION sql_mode = '';

-- locales_quest <- quest_template_locale
INSERT INTO wotlkmangos.locales_quest (`entry`, `Title_loc2`, `Details_loc2`, `Objectives_loc2`, `EndText_loc2`, `CompletedText_loc2`, `ObjectiveText1_loc2`, `ObjectiveText2_loc2`, `ObjectiveText3_loc2`, `ObjectiveText4_loc2`)
SELECT s.`ID`, NULLIF(s.`Title`,''), NULLIF(s.`Details`,''), NULLIF(s.`Objectives`,''), NULLIF(s.`EndText`,''), NULLIF(s.`CompletedText`,''), NULLIF(s.`ObjectiveText1`,''), NULLIF(s.`ObjectiveText2`,''), NULLIF(s.`ObjectiveText3`,''), NULLIF(s.`ObjectiveText4`,'')
FROM ac_locales.quest_template_locale s
JOIN wotlkmangos.quest_template b ON b.`entry` = s.`ID`
WHERE s.`locale` = 'frFR' AND (COALESCE(s.`Title`,'') <> '' OR COALESCE(s.`Details`,'') <> '' OR COALESCE(s.`Objectives`,'') <> '' OR COALESCE(s.`EndText`,'') <> '' OR COALESCE(s.`CompletedText`,'') <> '' OR COALESCE(s.`ObjectiveText1`,'') <> '' OR COALESCE(s.`ObjectiveText2`,'') <> '' OR COALESCE(s.`ObjectiveText3`,'') <> '' OR COALESCE(s.`ObjectiveText4`,'') <> '')
ON DUPLICATE KEY UPDATE
  `Title_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`Title_loc2`,'') = '', COALESCE(VALUES(`Title_loc2`), wotlkmangos.locales_quest.`Title_loc2`), wotlkmangos.locales_quest.`Title_loc2`),
  `Details_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`Details_loc2`,'') = '', COALESCE(VALUES(`Details_loc2`), wotlkmangos.locales_quest.`Details_loc2`), wotlkmangos.locales_quest.`Details_loc2`),
  `Objectives_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`Objectives_loc2`,'') = '', COALESCE(VALUES(`Objectives_loc2`), wotlkmangos.locales_quest.`Objectives_loc2`), wotlkmangos.locales_quest.`Objectives_loc2`),
  `EndText_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`EndText_loc2`,'') = '', COALESCE(VALUES(`EndText_loc2`), wotlkmangos.locales_quest.`EndText_loc2`), wotlkmangos.locales_quest.`EndText_loc2`),
  `CompletedText_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`CompletedText_loc2`,'') = '', COALESCE(VALUES(`CompletedText_loc2`), wotlkmangos.locales_quest.`CompletedText_loc2`), wotlkmangos.locales_quest.`CompletedText_loc2`),
  `ObjectiveText1_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`ObjectiveText1_loc2`,'') = '', COALESCE(VALUES(`ObjectiveText1_loc2`), wotlkmangos.locales_quest.`ObjectiveText1_loc2`), wotlkmangos.locales_quest.`ObjectiveText1_loc2`),
  `ObjectiveText2_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`ObjectiveText2_loc2`,'') = '', COALESCE(VALUES(`ObjectiveText2_loc2`), wotlkmangos.locales_quest.`ObjectiveText2_loc2`), wotlkmangos.locales_quest.`ObjectiveText2_loc2`),
  `ObjectiveText3_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`ObjectiveText3_loc2`,'') = '', COALESCE(VALUES(`ObjectiveText3_loc2`), wotlkmangos.locales_quest.`ObjectiveText3_loc2`), wotlkmangos.locales_quest.`ObjectiveText3_loc2`),
  `ObjectiveText4_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`ObjectiveText4_loc2`,'') = '', COALESCE(VALUES(`ObjectiveText4_loc2`), wotlkmangos.locales_quest.`ObjectiveText4_loc2`), wotlkmangos.locales_quest.`ObjectiveText4_loc2`);
SELECT 'locales_quest <- quest_template_locale' AS `table`, ROW_COUNT() AS rows_affected;

-- locales_quest <- quest_offer_reward_locale
INSERT INTO wotlkmangos.locales_quest (`entry`, `OfferRewardText_loc2`)
SELECT s.`ID`, NULLIF(s.`RewardText`,'')
FROM ac_locales.quest_offer_reward_locale s
JOIN wotlkmangos.quest_template b ON b.`entry` = s.`ID`
WHERE s.`locale` = 'frFR' AND (COALESCE(s.`RewardText`,'') <> '')
ON DUPLICATE KEY UPDATE
  `OfferRewardText_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`OfferRewardText_loc2`,'') = '', COALESCE(VALUES(`OfferRewardText_loc2`), wotlkmangos.locales_quest.`OfferRewardText_loc2`), wotlkmangos.locales_quest.`OfferRewardText_loc2`);
SELECT 'locales_quest <- quest_offer_reward_locale' AS `table`, ROW_COUNT() AS rows_affected;

-- locales_quest <- quest_request_items_locale
INSERT INTO wotlkmangos.locales_quest (`entry`, `RequestItemsText_loc2`)
SELECT s.`ID`, NULLIF(s.`CompletionText`,'')
FROM ac_locales.quest_request_items_locale s
JOIN wotlkmangos.quest_template b ON b.`entry` = s.`ID`
WHERE s.`locale` = 'frFR' AND (COALESCE(s.`CompletionText`,'') <> '')
ON DUPLICATE KEY UPDATE
  `RequestItemsText_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`RequestItemsText_loc2`,'') = '', COALESCE(VALUES(`RequestItemsText_loc2`), wotlkmangos.locales_quest.`RequestItemsText_loc2`), wotlkmangos.locales_quest.`RequestItemsText_loc2`);
SELECT 'locales_quest <- quest_request_items_locale' AS `table`, ROW_COUNT() AS rows_affected;

-- locales_creature <- creature_template_locale
INSERT INTO wotlkmangos.locales_creature (`entry`, `name_loc2`, `subname_loc2`)
SELECT s.`entry`, NULLIF(s.`Name`,''), NULLIF(s.`Title`,'')
FROM ac_locales.creature_template_locale s
JOIN wotlkmangos.creature_template b ON b.`Entry` = s.`entry`
WHERE s.`locale` = 'frFR' AND (COALESCE(s.`Name`,'') <> '' OR COALESCE(s.`Title`,'') <> '')
ON DUPLICATE KEY UPDATE
  `name_loc2` = IF(COALESCE(wotlkmangos.locales_creature.`name_loc2`,'') = '', COALESCE(VALUES(`name_loc2`), wotlkmangos.locales_creature.`name_loc2`), wotlkmangos.locales_creature.`name_loc2`),
  `subname_loc2` = IF(COALESCE(wotlkmangos.locales_creature.`subname_loc2`,'') = '', COALESCE(VALUES(`subname_loc2`), wotlkmangos.locales_creature.`subname_loc2`), wotlkmangos.locales_creature.`subname_loc2`);
SELECT 'locales_creature <- creature_template_locale' AS `table`, ROW_COUNT() AS rows_affected;

-- locales_gameobject <- gameobject_template_locale
INSERT INTO wotlkmangos.locales_gameobject (`entry`, `name_loc2`)
SELECT s.`entry`, NULLIF(s.`name`,'')
FROM ac_locales.gameobject_template_locale s
JOIN wotlkmangos.gameobject_template b ON b.`entry` = s.`entry`
WHERE s.`locale` = 'frFR' AND (COALESCE(s.`name`,'') <> '')
ON DUPLICATE KEY UPDATE
  `name_loc2` = IF(COALESCE(wotlkmangos.locales_gameobject.`name_loc2`,'') = '', COALESCE(VALUES(`name_loc2`), wotlkmangos.locales_gameobject.`name_loc2`), wotlkmangos.locales_gameobject.`name_loc2`);
SELECT 'locales_gameobject <- gameobject_template_locale' AS `table`, ROW_COUNT() AS rows_affected;

-- locales_item <- item_template_locale
INSERT INTO wotlkmangos.locales_item (`entry`, `name_loc2`, `description_loc2`)
SELECT s.`ID`, NULLIF(s.`Name`,''), NULLIF(s.`Description`,'')
FROM ac_locales.item_template_locale s
JOIN wotlkmangos.item_template b ON b.`entry` = s.`ID`
WHERE s.`locale` = 'frFR' AND (COALESCE(s.`Name`,'') <> '' OR COALESCE(s.`Description`,'') <> '')
ON DUPLICATE KEY UPDATE
  `name_loc2` = IF(COALESCE(wotlkmangos.locales_item.`name_loc2`,'') = '', COALESCE(VALUES(`name_loc2`), wotlkmangos.locales_item.`name_loc2`), wotlkmangos.locales_item.`name_loc2`),
  `description_loc2` = IF(COALESCE(wotlkmangos.locales_item.`description_loc2`,'') = '', COALESCE(VALUES(`description_loc2`), wotlkmangos.locales_item.`description_loc2`), wotlkmangos.locales_item.`description_loc2`);
SELECT 'locales_item <- item_template_locale' AS `table`, ROW_COUNT() AS rows_affected;

-- locales_page_text <- page_text_locale
INSERT INTO wotlkmangos.locales_page_text (`entry`, `Text_loc2`)
SELECT s.`ID`, NULLIF(s.`Text`,'')
FROM ac_locales.page_text_locale s
JOIN wotlkmangos.page_text b ON b.`entry` = s.`ID`
WHERE s.`locale` = 'frFR' AND (COALESCE(s.`Text`,'') <> '')
ON DUPLICATE KEY UPDATE
  `Text_loc2` = IF(COALESCE(wotlkmangos.locales_page_text.`Text_loc2`,'') = '', COALESCE(VALUES(`Text_loc2`), wotlkmangos.locales_page_text.`Text_loc2`), wotlkmangos.locales_page_text.`Text_loc2`);
SELECT 'locales_page_text <- page_text_locale' AS `table`, ROW_COUNT() AS rows_affected;

-- locales_npc_text <- npc_text_locale
INSERT INTO wotlkmangos.locales_npc_text (`entry`, `Text0_0_loc2`, `Text0_1_loc2`, `Text1_0_loc2`, `Text1_1_loc2`, `Text2_0_loc2`, `Text2_1_loc2`, `Text3_0_loc2`, `Text3_1_loc2`, `Text4_0_loc2`, `Text4_1_loc2`, `Text5_0_loc2`, `Text5_1_loc2`, `Text6_0_loc2`, `Text6_1_loc2`, `Text7_0_loc2`, `Text7_1_loc2`)
SELECT s.`ID`, NULLIF(s.`Text0_0`,''), NULLIF(s.`Text0_1`,''), NULLIF(s.`Text1_0`,''), NULLIF(s.`Text1_1`,''), NULLIF(s.`Text2_0`,''), NULLIF(s.`Text2_1`,''), NULLIF(s.`Text3_0`,''), NULLIF(s.`Text3_1`,''), NULLIF(s.`Text4_0`,''), NULLIF(s.`Text4_1`,''), NULLIF(s.`Text5_0`,''), NULLIF(s.`Text5_1`,''), NULLIF(s.`Text6_0`,''), NULLIF(s.`Text6_1`,''), NULLIF(s.`Text7_0`,''), NULLIF(s.`Text7_1`,'')
FROM ac_locales.npc_text_locale s
JOIN wotlkmangos.npc_text b ON b.`ID` = s.`ID`
WHERE s.`Locale` = 'frFR' AND (COALESCE(s.`Text0_0`,'') <> '' OR COALESCE(s.`Text0_1`,'') <> '' OR COALESCE(s.`Text1_0`,'') <> '' OR COALESCE(s.`Text1_1`,'') <> '' OR COALESCE(s.`Text2_0`,'') <> '' OR COALESCE(s.`Text2_1`,'') <> '' OR COALESCE(s.`Text3_0`,'') <> '' OR COALESCE(s.`Text3_1`,'') <> '' OR COALESCE(s.`Text4_0`,'') <> '' OR COALESCE(s.`Text4_1`,'') <> '' OR COALESCE(s.`Text5_0`,'') <> '' OR COALESCE(s.`Text5_1`,'') <> '' OR COALESCE(s.`Text6_0`,'') <> '' OR COALESCE(s.`Text6_1`,'') <> '' OR COALESCE(s.`Text7_0`,'') <> '' OR COALESCE(s.`Text7_1`,'') <> '')
ON DUPLICATE KEY UPDATE
  `Text0_0_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text0_0_loc2`,'') = '', COALESCE(VALUES(`Text0_0_loc2`), wotlkmangos.locales_npc_text.`Text0_0_loc2`), wotlkmangos.locales_npc_text.`Text0_0_loc2`),
  `Text0_1_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text0_1_loc2`,'') = '', COALESCE(VALUES(`Text0_1_loc2`), wotlkmangos.locales_npc_text.`Text0_1_loc2`), wotlkmangos.locales_npc_text.`Text0_1_loc2`),
  `Text1_0_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text1_0_loc2`,'') = '', COALESCE(VALUES(`Text1_0_loc2`), wotlkmangos.locales_npc_text.`Text1_0_loc2`), wotlkmangos.locales_npc_text.`Text1_0_loc2`),
  `Text1_1_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text1_1_loc2`,'') = '', COALESCE(VALUES(`Text1_1_loc2`), wotlkmangos.locales_npc_text.`Text1_1_loc2`), wotlkmangos.locales_npc_text.`Text1_1_loc2`),
  `Text2_0_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text2_0_loc2`,'') = '', COALESCE(VALUES(`Text2_0_loc2`), wotlkmangos.locales_npc_text.`Text2_0_loc2`), wotlkmangos.locales_npc_text.`Text2_0_loc2`),
  `Text2_1_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text2_1_loc2`,'') = '', COALESCE(VALUES(`Text2_1_loc2`), wotlkmangos.locales_npc_text.`Text2_1_loc2`), wotlkmangos.locales_npc_text.`Text2_1_loc2`),
  `Text3_0_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text3_0_loc2`,'') = '', COALESCE(VALUES(`Text3_0_loc2`), wotlkmangos.locales_npc_text.`Text3_0_loc2`), wotlkmangos.locales_npc_text.`Text3_0_loc2`),
  `Text3_1_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text3_1_loc2`,'') = '', COALESCE(VALUES(`Text3_1_loc2`), wotlkmangos.locales_npc_text.`Text3_1_loc2`), wotlkmangos.locales_npc_text.`Text3_1_loc2`),
  `Text4_0_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text4_0_loc2`,'') = '', COALESCE(VALUES(`Text4_0_loc2`), wotlkmangos.locales_npc_text.`Text4_0_loc2`), wotlkmangos.locales_npc_text.`Text4_0_loc2`),
  `Text4_1_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text4_1_loc2`,'') = '', COALESCE(VALUES(`Text4_1_loc2`), wotlkmangos.locales_npc_text.`Text4_1_loc2`), wotlkmangos.locales_npc_text.`Text4_1_loc2`),
  `Text5_0_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text5_0_loc2`,'') = '', COALESCE(VALUES(`Text5_0_loc2`), wotlkmangos.locales_npc_text.`Text5_0_loc2`), wotlkmangos.locales_npc_text.`Text5_0_loc2`),
  `Text5_1_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text5_1_loc2`,'') = '', COALESCE(VALUES(`Text5_1_loc2`), wotlkmangos.locales_npc_text.`Text5_1_loc2`), wotlkmangos.locales_npc_text.`Text5_1_loc2`),
  `Text6_0_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text6_0_loc2`,'') = '', COALESCE(VALUES(`Text6_0_loc2`), wotlkmangos.locales_npc_text.`Text6_0_loc2`), wotlkmangos.locales_npc_text.`Text6_0_loc2`),
  `Text6_1_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text6_1_loc2`,'') = '', COALESCE(VALUES(`Text6_1_loc2`), wotlkmangos.locales_npc_text.`Text6_1_loc2`), wotlkmangos.locales_npc_text.`Text6_1_loc2`),
  `Text7_0_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text7_0_loc2`,'') = '', COALESCE(VALUES(`Text7_0_loc2`), wotlkmangos.locales_npc_text.`Text7_0_loc2`), wotlkmangos.locales_npc_text.`Text7_0_loc2`),
  `Text7_1_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text7_1_loc2`,'') = '', COALESCE(VALUES(`Text7_1_loc2`), wotlkmangos.locales_npc_text.`Text7_1_loc2`), wotlkmangos.locales_npc_text.`Text7_1_loc2`);
SELECT 'locales_npc_text <- npc_text_locale' AS `table`, ROW_COUNT() AS rows_affected;
