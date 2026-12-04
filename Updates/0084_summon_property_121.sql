-- Creatures summoned with summon property 121 (battle standards, wards, totems without a totem slot)
-- They are wild summons, not Totem objects: their template roots them, stops their melee and casts their aura on spawn.

-- Rooted and never melee: SESSILE (256) and NO_MELEE_FLEE (1048576)
UPDATE `creature_template` SET `StaticFlags1` = `StaticFlags1`|1048832 WHERE `entry` IN (6386,7785,8510,10218,14465,14466,14751,14752,15112,20208,20343,20687,22318,22322,23811,24224,26534); -- 20687, 22322: heroic templates

-- TotemAI casts its creature to Totem, which a wild summon is not
UPDATE `creature_template` SET `AIName` = '' WHERE `entry` IN (8510,10218,15112,20208,22318,23811,24224) AND `AIName` = 'TotemAI';

-- Aura cast on spawn (Atal'ai Totem: Updates/Instances/109_sunken_temple.sql)
DELETE FROM `creature_template_addon` WHERE `entry` IN (6386,7785,10218,14465,14466,14751,14752,20208,22318,22322);
INSERT INTO `creature_template_addon` (`entry`, `auras`) VALUES
(6386, '8833'), -- Ward of Zanzil
(7785, '11087'), -- Ward of Zum'rah
(10218, '15872'), -- Superior Healing Ward
(14465, '23033'), -- Alliance Battle Standard
(14466, '23036'), -- Horde Battle Standard
(14751, '23576'), -- Frostwolf Battle Standard
(14752, '23574'), -- Stormpike Battle Standard
(20208, '34978'), -- Mennu's Healing Ward
(22318, '38778'), -- Spirit Calling Totem
(22322, '38799'); -- Mennu's Healing Ward (1)

-- Alliance Battle Standard carries the Alliance aura
UPDATE `creature_template_spells` SET `spell1` = 23033 WHERE `entry` = 14465;
