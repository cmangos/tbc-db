-- Naberius 20483: Chains of Naberius 36146 only with more than one enemy on the threat list (guessed), never on a lone player
-- Combat condition 105: more than one unit on the threat list, players, pets and guardians alike.
-- Target 103: a player within the 40 yards of the spell; no target is passed, the spell charms one player of that area itself.
DELETE FROM `creature_spell_list_entry` WHERE `Id` = 2048301;
INSERT INTO `creature_spell_list_entry` (`Id`, `Name`, `ChanceSupportAction`, `ChanceRangedAttack`) VALUES
(2048301, 'Netherstorm - Naberius', 0, 0);

DELETE FROM `creature_spell_list` WHERE `Id` = 2048301;
INSERT INTO `creature_spell_list` (`Id`, `Position`, `SpellId`, `Flags`, `CombatCondition`, `TargetId`, `ScriptId`, `Availability`, `Probability`, `InitialMin`, `InitialMax`, `RepeatMin`, `RepeatMax`, `Comments`) VALUES
(2048301, 1, 36146, 0, 105, 103, 0, 100, 0, 15000, 15000, 15000, 15000, 'Naberius - Chains of Naberius - more than one enemy');

UPDATE `creature_template` SET `SpellList` = 2048301 WHERE `entry` = 20483;
