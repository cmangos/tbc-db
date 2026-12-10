-- q.10540 'The Cipher of Damnation - Ar'tor's Charge'
-- Veneratus Spawn Node 21334 (npc_veneratus_spawn_node): Veneratus the Many 20427 appears on a node once a Spirit Hunter 21332
-- comes within 40 yards of it, in line of sight, unless a living Veneratus is within 210 yards. One static node stands on each
-- of the five spots south of Illidari Point; they are 65 to 71 yards apart, so the hunter of a player crossing that line
-- passes within 40 yards of one of them.
-- Part of cmangos/issues#4324
UPDATE `creature` SET `MovementType` = 0 WHERE `guid` = 74706;
DELETE FROM `creature_movement` WHERE `id` = 74706;
DELETE FROM `creature` WHERE `guid` BETWEEN 5307054 AND 5307057;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `spawndist`, `MovementType`) VALUES
(5307054, 21334, 530, 1, -4048.727, 2483.311, 137.8188, 3.752458, 120, 120, 0, 0),
(5307055, 21334, 530, 1, -4050.093, 2548.791, 132.2403, 3.577925, 120, 120, 0, 0),
(5307056, 21334, 530, 1, -4114.920, 2531.653, 141.4820, 1.378810, 120, 120, 0, 0),
(5307057, 21334, 530, 1, -4053.733, 2687.441, 139.9305, 3.804818, 120, 120, 0, 0);
