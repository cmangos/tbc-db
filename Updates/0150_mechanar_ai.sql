-- Tempest-Forge Patroller AI 19166 - 21543
-- Charged Arcane Missile rnd proof: https://youtu.be/quPzpHZUWJU?t=393

DELETE FROM `creature_template_spells` WHERE `entry` IN (19166, 21543);

DELETE FROM `creature_spell_list_entry` WHERE `Id` IN (1916601, 2154301);
INSERT INTO `creature_spell_list_entry` (`Id`, `Name`, `ChanceSupportAction`, `ChanceRangedAttack`) VALUES
(1916601, 'The Mechanar - Tempest-Forge Patroller - Normal', 0, 0),
(2154301, 'The Mechanar - Tempest-Forge Patroller - Heroic', 0, 0);

DELETE FROM `creature_spell_list` WHERE `Id` IN (1916601, 2154301);
INSERT INTO `creature_spell_list` (`Id`, `Position`, `SpellId`, `Flags`, `CombatCondition`, `TargetId`, `ScriptId`, `Availability`, `Probability`, `InitialMin`, `InitialMax`, `RepeatMin`, `RepeatMax`, `Comments`) VALUES
(1916601, 1, 35011, 0, -1, 1, 0, 100, 0, 12000, 18000, 12000, 21000, 'Tempest-Forge Patroller - Knockdown - current'),
(1916601, 2, 35012, 0, -1, 100, 0, 100, 0, 6000, 16000, 6000, 16000, 'Tempest-Forge Patroller - Charged Arcane Missile random'),
-- Heroic
(2154301, 1, 35011, 0, -1, 1, 0, 100, 0, 12000, 18000, 12000, 21000, 'Tempest-Forge Patroller - Knockdown - current'),
(2154301, 2, 38941, 0, -1, 100, 0, 100, 0, 6000, 16000, 6000, 16000, 'Tempest-Forge Patroller - Charged Arcane Missile random');

UPDATE `creature_template` SET `SpellList` = 1916601 WHERE `entry` = 19166;
UPDATE `creature_template` SET `SpellList` = 2154301 WHERE `entry` = 21543;
