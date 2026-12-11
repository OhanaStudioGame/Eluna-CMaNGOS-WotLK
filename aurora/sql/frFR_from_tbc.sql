-- Copy French (loc2) translations from tbcmangos into wotlkmangos (Vanilla + TBC content).
-- Only rows whose entry exists in the matching wotlkmangos table are copied.
-- Existing non-empty French text in wotlkmangos is kept as is.
SET NAMES utf8;

-- locales_quest
INSERT INTO wotlkmangos.locales_quest (`entry`, `Title_loc2`, `Details_loc2`, `Objectives_loc2`, `OfferRewardText_loc2`, `RequestItemsText_loc2`, `EndText_loc2`, `ObjectiveText1_loc2`, `ObjectiveText2_loc2`, `ObjectiveText3_loc2`, `ObjectiveText4_loc2`)
SELECT t.`entry`, t.`Title_loc2`, t.`Details_loc2`, t.`Objectives_loc2`, t.`OfferRewardText_loc2`, t.`RequestItemsText_loc2`, t.`EndText_loc2`, t.`ObjectiveText1_loc2`, t.`ObjectiveText2_loc2`, t.`ObjectiveText3_loc2`, t.`ObjectiveText4_loc2`
FROM tbcmangos.locales_quest t
JOIN wotlkmangos.quest_template b ON b.`entry` = t.`entry`
WHERE COALESCE(t.`Title_loc2`,'') <> '' OR COALESCE(t.`Details_loc2`,'') <> '' OR COALESCE(t.`Objectives_loc2`,'') <> '' OR COALESCE(t.`OfferRewardText_loc2`,'') <> '' OR COALESCE(t.`RequestItemsText_loc2`,'') <> '' OR COALESCE(t.`EndText_loc2`,'') <> '' OR COALESCE(t.`ObjectiveText1_loc2`,'') <> '' OR COALESCE(t.`ObjectiveText2_loc2`,'') <> '' OR COALESCE(t.`ObjectiveText3_loc2`,'') <> '' OR COALESCE(t.`ObjectiveText4_loc2`,'') <> ''
ON DUPLICATE KEY UPDATE
  `Title_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`Title_loc2`,'') = '', VALUES(`Title_loc2`), wotlkmangos.locales_quest.`Title_loc2`),
  `Details_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`Details_loc2`,'') = '', VALUES(`Details_loc2`), wotlkmangos.locales_quest.`Details_loc2`),
  `Objectives_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`Objectives_loc2`,'') = '', VALUES(`Objectives_loc2`), wotlkmangos.locales_quest.`Objectives_loc2`),
  `OfferRewardText_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`OfferRewardText_loc2`,'') = '', VALUES(`OfferRewardText_loc2`), wotlkmangos.locales_quest.`OfferRewardText_loc2`),
  `RequestItemsText_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`RequestItemsText_loc2`,'') = '', VALUES(`RequestItemsText_loc2`), wotlkmangos.locales_quest.`RequestItemsText_loc2`),
  `EndText_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`EndText_loc2`,'') = '', VALUES(`EndText_loc2`), wotlkmangos.locales_quest.`EndText_loc2`),
  `ObjectiveText1_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`ObjectiveText1_loc2`,'') = '', VALUES(`ObjectiveText1_loc2`), wotlkmangos.locales_quest.`ObjectiveText1_loc2`),
  `ObjectiveText2_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`ObjectiveText2_loc2`,'') = '', VALUES(`ObjectiveText2_loc2`), wotlkmangos.locales_quest.`ObjectiveText2_loc2`),
  `ObjectiveText3_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`ObjectiveText3_loc2`,'') = '', VALUES(`ObjectiveText3_loc2`), wotlkmangos.locales_quest.`ObjectiveText3_loc2`),
  `ObjectiveText4_loc2` = IF(COALESCE(wotlkmangos.locales_quest.`ObjectiveText4_loc2`,'') = '', VALUES(`ObjectiveText4_loc2`), wotlkmangos.locales_quest.`ObjectiveText4_loc2`);
SELECT 'locales_quest' AS `table`, ROW_COUNT() AS rows_affected;

-- locales_item
INSERT INTO wotlkmangos.locales_item (`entry`, `name_loc2`, `description_loc2`)
SELECT t.`entry`, t.`name_loc2`, t.`description_loc2`
FROM tbcmangos.locales_item t
JOIN wotlkmangos.item_template b ON b.`entry` = t.`entry`
WHERE COALESCE(t.`name_loc2`,'') <> '' OR COALESCE(t.`description_loc2`,'') <> ''
ON DUPLICATE KEY UPDATE
  `name_loc2` = IF(COALESCE(wotlkmangos.locales_item.`name_loc2`,'') = '', VALUES(`name_loc2`), wotlkmangos.locales_item.`name_loc2`),
  `description_loc2` = IF(COALESCE(wotlkmangos.locales_item.`description_loc2`,'') = '', VALUES(`description_loc2`), wotlkmangos.locales_item.`description_loc2`);
SELECT 'locales_item' AS `table`, ROW_COUNT() AS rows_affected;

-- locales_creature
INSERT INTO wotlkmangos.locales_creature (`entry`, `name_loc2`, `subname_loc2`)
SELECT t.`entry`, t.`name_loc2`, t.`subname_loc2`
FROM tbcmangos.locales_creature t
JOIN wotlkmangos.creature_template b ON b.`Entry` = t.`entry`
WHERE COALESCE(t.`name_loc2`,'') <> '' OR COALESCE(t.`subname_loc2`,'') <> ''
ON DUPLICATE KEY UPDATE
  `name_loc2` = IF(COALESCE(wotlkmangos.locales_creature.`name_loc2`,'') = '', VALUES(`name_loc2`), wotlkmangos.locales_creature.`name_loc2`),
  `subname_loc2` = IF(COALESCE(wotlkmangos.locales_creature.`subname_loc2`,'') = '', VALUES(`subname_loc2`), wotlkmangos.locales_creature.`subname_loc2`);
SELECT 'locales_creature' AS `table`, ROW_COUNT() AS rows_affected;

-- locales_gameobject
INSERT INTO wotlkmangos.locales_gameobject (`entry`, `name_loc2`, `opening_text_loc2`, `closing_text_loc2`)
SELECT t.`entry`, t.`name_loc2`, t.`opening_text_loc2`, t.`closing_text_loc2`
FROM tbcmangos.locales_gameobject t
JOIN wotlkmangos.gameobject_template b ON b.`entry` = t.`entry`
WHERE COALESCE(t.`name_loc2`,'') <> '' OR COALESCE(t.`opening_text_loc2`,'') <> '' OR COALESCE(t.`closing_text_loc2`,'') <> ''
ON DUPLICATE KEY UPDATE
  `name_loc2` = IF(COALESCE(wotlkmangos.locales_gameobject.`name_loc2`,'') = '', VALUES(`name_loc2`), wotlkmangos.locales_gameobject.`name_loc2`),
  `opening_text_loc2` = IF(COALESCE(wotlkmangos.locales_gameobject.`opening_text_loc2`,'') = '', VALUES(`opening_text_loc2`), wotlkmangos.locales_gameobject.`opening_text_loc2`),
  `closing_text_loc2` = IF(COALESCE(wotlkmangos.locales_gameobject.`closing_text_loc2`,'') = '', VALUES(`closing_text_loc2`), wotlkmangos.locales_gameobject.`closing_text_loc2`);
SELECT 'locales_gameobject' AS `table`, ROW_COUNT() AS rows_affected;

-- locales_page_text
INSERT INTO wotlkmangos.locales_page_text (`entry`, `Text_loc2`)
SELECT t.`entry`, t.`Text_loc2`
FROM tbcmangos.locales_page_text t
JOIN wotlkmangos.page_text b ON b.`entry` = t.`entry`
WHERE COALESCE(t.`Text_loc2`,'') <> ''
ON DUPLICATE KEY UPDATE
  `Text_loc2` = IF(COALESCE(wotlkmangos.locales_page_text.`Text_loc2`,'') = '', VALUES(`Text_loc2`), wotlkmangos.locales_page_text.`Text_loc2`);
SELECT 'locales_page_text' AS `table`, ROW_COUNT() AS rows_affected;

-- locales_npc_text
INSERT INTO wotlkmangos.locales_npc_text (`entry`, `Text0_0_loc2`, `Text0_1_loc2`, `Text1_0_loc2`, `Text1_1_loc2`, `Text2_0_loc2`, `Text2_1_loc2`, `Text3_0_loc2`, `Text3_1_loc2`, `Text4_0_loc2`, `Text4_1_loc2`, `Text5_0_loc2`, `Text5_1_loc2`, `Text6_0_loc2`, `Text6_1_loc2`, `Text7_0_loc2`, `Text7_1_loc2`)
SELECT t.`entry`, t.`Text0_0_loc2`, t.`Text0_1_loc2`, t.`Text1_0_loc2`, t.`Text1_1_loc2`, t.`Text2_0_loc2`, t.`Text2_1_loc2`, t.`Text3_0_loc2`, t.`Text3_1_loc2`, t.`Text4_0_loc2`, t.`Text4_1_loc2`, t.`Text5_0_loc2`, t.`Text5_1_loc2`, t.`Text6_0_loc2`, t.`Text6_1_loc2`, t.`Text7_0_loc2`, t.`Text7_1_loc2`
FROM tbcmangos.locales_npc_text t
JOIN wotlkmangos.npc_text b ON b.`ID` = t.`entry`
WHERE COALESCE(t.`Text0_0_loc2`,'') <> '' OR COALESCE(t.`Text0_1_loc2`,'') <> '' OR COALESCE(t.`Text1_0_loc2`,'') <> '' OR COALESCE(t.`Text1_1_loc2`,'') <> '' OR COALESCE(t.`Text2_0_loc2`,'') <> '' OR COALESCE(t.`Text2_1_loc2`,'') <> '' OR COALESCE(t.`Text3_0_loc2`,'') <> '' OR COALESCE(t.`Text3_1_loc2`,'') <> '' OR COALESCE(t.`Text4_0_loc2`,'') <> '' OR COALESCE(t.`Text4_1_loc2`,'') <> '' OR COALESCE(t.`Text5_0_loc2`,'') <> '' OR COALESCE(t.`Text5_1_loc2`,'') <> '' OR COALESCE(t.`Text6_0_loc2`,'') <> '' OR COALESCE(t.`Text6_1_loc2`,'') <> '' OR COALESCE(t.`Text7_0_loc2`,'') <> '' OR COALESCE(t.`Text7_1_loc2`,'') <> ''
ON DUPLICATE KEY UPDATE
  `Text0_0_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text0_0_loc2`,'') = '', VALUES(`Text0_0_loc2`), wotlkmangos.locales_npc_text.`Text0_0_loc2`),
  `Text0_1_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text0_1_loc2`,'') = '', VALUES(`Text0_1_loc2`), wotlkmangos.locales_npc_text.`Text0_1_loc2`),
  `Text1_0_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text1_0_loc2`,'') = '', VALUES(`Text1_0_loc2`), wotlkmangos.locales_npc_text.`Text1_0_loc2`),
  `Text1_1_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text1_1_loc2`,'') = '', VALUES(`Text1_1_loc2`), wotlkmangos.locales_npc_text.`Text1_1_loc2`),
  `Text2_0_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text2_0_loc2`,'') = '', VALUES(`Text2_0_loc2`), wotlkmangos.locales_npc_text.`Text2_0_loc2`),
  `Text2_1_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text2_1_loc2`,'') = '', VALUES(`Text2_1_loc2`), wotlkmangos.locales_npc_text.`Text2_1_loc2`),
  `Text3_0_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text3_0_loc2`,'') = '', VALUES(`Text3_0_loc2`), wotlkmangos.locales_npc_text.`Text3_0_loc2`),
  `Text3_1_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text3_1_loc2`,'') = '', VALUES(`Text3_1_loc2`), wotlkmangos.locales_npc_text.`Text3_1_loc2`),
  `Text4_0_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text4_0_loc2`,'') = '', VALUES(`Text4_0_loc2`), wotlkmangos.locales_npc_text.`Text4_0_loc2`),
  `Text4_1_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text4_1_loc2`,'') = '', VALUES(`Text4_1_loc2`), wotlkmangos.locales_npc_text.`Text4_1_loc2`),
  `Text5_0_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text5_0_loc2`,'') = '', VALUES(`Text5_0_loc2`), wotlkmangos.locales_npc_text.`Text5_0_loc2`),
  `Text5_1_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text5_1_loc2`,'') = '', VALUES(`Text5_1_loc2`), wotlkmangos.locales_npc_text.`Text5_1_loc2`),
  `Text6_0_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text6_0_loc2`,'') = '', VALUES(`Text6_0_loc2`), wotlkmangos.locales_npc_text.`Text6_0_loc2`),
  `Text6_1_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text6_1_loc2`,'') = '', VALUES(`Text6_1_loc2`), wotlkmangos.locales_npc_text.`Text6_1_loc2`),
  `Text7_0_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text7_0_loc2`,'') = '', VALUES(`Text7_0_loc2`), wotlkmangos.locales_npc_text.`Text7_0_loc2`),
  `Text7_1_loc2` = IF(COALESCE(wotlkmangos.locales_npc_text.`Text7_1_loc2`,'') = '', VALUES(`Text7_1_loc2`), wotlkmangos.locales_npc_text.`Text7_1_loc2`);
SELECT 'locales_npc_text' AS `table`, ROW_COUNT() AS rows_affected;

-- locales_gossip_menu_option
INSERT INTO wotlkmangos.locales_gossip_menu_option (`menu_id`, `id`, `option_text_loc2`, `box_text_loc2`)
SELECT t.`menu_id`, t.`id`, t.`option_text_loc2`, t.`box_text_loc2`
FROM tbcmangos.locales_gossip_menu_option t
JOIN wotlkmangos.gossip_menu_option b ON b.`menu_id` = t.`menu_id` AND b.`id` = t.`id`
WHERE COALESCE(t.`option_text_loc2`,'') <> '' OR COALESCE(t.`box_text_loc2`,'') <> ''
ON DUPLICATE KEY UPDATE
  `option_text_loc2` = IF(COALESCE(wotlkmangos.locales_gossip_menu_option.`option_text_loc2`,'') = '', VALUES(`option_text_loc2`), wotlkmangos.locales_gossip_menu_option.`option_text_loc2`),
  `box_text_loc2` = IF(COALESCE(wotlkmangos.locales_gossip_menu_option.`box_text_loc2`,'') = '', VALUES(`box_text_loc2`), wotlkmangos.locales_gossip_menu_option.`box_text_loc2`);
SELECT 'locales_gossip_menu_option' AS `table`, ROW_COUNT() AS rows_affected;

-- locales_points_of_interest
INSERT INTO wotlkmangos.locales_points_of_interest (`entry`, `icon_name_loc2`)
SELECT t.`entry`, t.`icon_name_loc2`
FROM tbcmangos.locales_points_of_interest t
JOIN wotlkmangos.points_of_interest b ON b.`entry` = t.`entry`
WHERE COALESCE(t.`icon_name_loc2`,'') <> ''
ON DUPLICATE KEY UPDATE
  `icon_name_loc2` = IF(COALESCE(wotlkmangos.locales_points_of_interest.`icon_name_loc2`,'') = '', VALUES(`icon_name_loc2`), wotlkmangos.locales_points_of_interest.`icon_name_loc2`);
SELECT 'locales_points_of_interest' AS `table`, ROW_COUNT() AS rows_affected;

-- locales_areatrigger_teleport
INSERT INTO wotlkmangos.locales_areatrigger_teleport (`Entry`, `Text_loc2`)
SELECT t.`Entry`, t.`Text_loc2`
FROM tbcmangos.locales_areatrigger_teleport t
JOIN wotlkmangos.areatrigger_teleport b ON b.`id` = t.`Entry`
WHERE COALESCE(t.`Text_loc2`,'') <> ''
ON DUPLICATE KEY UPDATE
  `Text_loc2` = IF(COALESCE(wotlkmangos.locales_areatrigger_teleport.`Text_loc2`,'') = '', VALUES(`Text_loc2`), wotlkmangos.locales_areatrigger_teleport.`Text_loc2`);
SELECT 'locales_areatrigger_teleport' AS `table`, ROW_COUNT() AS rows_affected;

-- locales_questgiver_greeting
INSERT INTO wotlkmangos.locales_questgiver_greeting (`Entry`, `Type`, `Text_loc2`)
SELECT t.`Entry`, t.`Type`, t.`Text_loc2`
FROM tbcmangos.locales_questgiver_greeting t
JOIN wotlkmangos.questgiver_greeting b ON b.`Entry` = t.`Entry` AND b.`Type` = t.`Type`
WHERE COALESCE(t.`Text_loc2`,'') <> ''
ON DUPLICATE KEY UPDATE
  `Text_loc2` = IF(COALESCE(wotlkmangos.locales_questgiver_greeting.`Text_loc2`,'') = '', VALUES(`Text_loc2`), wotlkmangos.locales_questgiver_greeting.`Text_loc2`);
SELECT 'locales_questgiver_greeting' AS `table`, ROW_COUNT() AS rows_affected;

-- locales_trainer_greeting
INSERT INTO wotlkmangos.locales_trainer_greeting (`Entry`, `Text_loc2`)
SELECT t.`Entry`, t.`Text_loc2`
FROM tbcmangos.locales_trainer_greeting t
JOIN wotlkmangos.trainer_greeting b ON b.`Entry` = t.`Entry`
WHERE COALESCE(t.`Text_loc2`,'') <> ''
ON DUPLICATE KEY UPDATE
  `Text_loc2` = IF(COALESCE(wotlkmangos.locales_trainer_greeting.`Text_loc2`,'') = '', VALUES(`Text_loc2`), wotlkmangos.locales_trainer_greeting.`Text_loc2`);
SELECT 'locales_trainer_greeting' AS `table`, ROW_COUNT() AS rows_affected;
