-- Call of the Falcon 34853 should only make the Bloodfalcons attack the called target, not the Bloodwarder Falconer or other nearby npcs
DELETE FROM `spell_script_target` WHERE `entry` = 34853;
INSERT INTO `spell_script_target` (`entry`, `type`, `targetEntry`, `inverseEffectMask`) VALUES
(34853, 1, 18155, 0); -- Bloodfalcon
