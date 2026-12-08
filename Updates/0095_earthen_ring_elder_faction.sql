-- Earthen Ring Elder 26221, Midsummer Fire Festival (game event 1)
-- Alliance cities: faction 1732 and NPC Appearance - Earthen Ring Alliance 46794
-- Horde cities: faction 1735 and NPC Appearance - Earthen Ring Horde 46795
-- Shattrath City keeps the template faction 1727, friendly to both sides, and no appearance aura
DELETE FROM `creature_spawn_data_template` WHERE `Entry` IN (2622101, 2622102);
INSERT INTO `creature_spawn_data_template` (`Entry`, `Faction`, `Name`) VALUES
(2622101, 1732, 'Earthen Ring Elder (26221) - Faction Alliance'),
(2622102, 1735, 'Earthen Ring Elder (26221) - Faction Horde');

DELETE FROM `creature_spawn_data` WHERE `Guid` IN (90494, 90499, 170404, 170493, 90495, 90496, 90508, 170494);
INSERT INTO `creature_spawn_data` (`Guid`, `Id`) VALUES
(90494, 2622101), -- Teldrassil
(90499, 2622101), -- Ironforge
(170404, 2622101), -- Stormwind City
(170493, 2622101), -- The Exodar
(90495, 2622102), -- Undercity
(90496, 2622102), -- Thunder Bluff
(90508, 2622102), -- Orgrimmar
(170494, 2622102); -- Silvermoon City

DELETE FROM `creature_addon` WHERE `guid` IN (90494, 90499, 170404, 170493, 90495, 90496, 90508, 170494);
INSERT INTO `creature_addon` (`guid`, `mount`, `stand_state`, `sheath_state`, `emote`, `moveflags`, `auras`) VALUES
(90494, 0, 0, 1, 0, 0, '46794'), -- Teldrassil
(90499, 0, 0, 1, 0, 0, '46794'), -- Ironforge
(170404, 0, 0, 1, 0, 0, '46794'), -- Stormwind City
(170493, 0, 0, 1, 0, 0, '46794'), -- The Exodar
(90495, 0, 0, 1, 0, 0, '46795'), -- Undercity
(90496, 0, 0, 1, 0, 0, '46795'), -- Thunder Bluff
(90508, 0, 0, 1, 0, 0, '46795'), -- Orgrimmar
(170494, 0, 0, 1, 0, 0, '46795'); -- Silvermoon City
