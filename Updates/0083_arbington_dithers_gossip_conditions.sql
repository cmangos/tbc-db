-- Alchemist Arbington (11056) and Apothecary Dithers (11057)
-- The vendor/cauldron gossip options were gated on the wrong faction's
-- "Mission Accomplished!" quest after q.5237/q.5238 were corrected.
-- Arbington is the Alliance NPC and must check q.5237; Dithers is the
-- Horde NPC and must check q.5238.
--
-- Condition 363 = q.5237 rewarded (Alliance)
-- Condition 364 = q.5238 rewarded (Horde)
-- Condition 365 = item 13370 missing AND q.5237 rewarded
-- Condition 366 = item 13370 missing AND q.5238 rewarded

-- Alchemist Arbington (Alliance, menu 3228)
UPDATE `gossip_menu_option` SET `condition_id` = 363 WHERE `menu_id` = 3228 AND `condition_id` = 364;
UPDATE `gossip_menu_option` SET `condition_id` = 365 WHERE `menu_id` = 3228 AND `condition_id` = 366;
UPDATE `gossip_menu` SET `condition_id` = 363 WHERE `entry` = 3228 AND `condition_id` = 364;

-- Apothecary Dithers (Horde, menu 3223)
UPDATE `gossip_menu_option` SET `condition_id` = 364 WHERE `menu_id` = 3223 AND `condition_id` = 363;
UPDATE `gossip_menu_option` SET `condition_id` = 366 WHERE `menu_id` = 3223 AND `condition_id` = 365;
UPDATE `gossip_menu` SET `condition_id` = 364 WHERE `entry` = 3223 AND `condition_id` = 363;
