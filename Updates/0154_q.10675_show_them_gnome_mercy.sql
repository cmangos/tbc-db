-- q.10675 'Show Them Gnome Mercy!' (Toshley's Station, Blade's Edge Mountains)
-- Fixes cmangos/issues#4081
-- Turn-in to Toshley 21691: three Gnome Spirits 21945 thank the player, dance and explode, leaving three Gnome Spirit Orbs 21946 that fly away
UPDATE `quest_template` SET `CompleteScript` = 10675 WHERE `entry` = 10675;
-- The spirits stand still; the orbs levitate and fly their whole path in one move, at 14 yards per second
UPDATE `creature_template` SET `MovementType` = 0 WHERE `Entry` = 21945;
UPDATE `creature_template` SET `InhabitType` = 4, `SpeedWalk` = 0.8, `SpeedRun` = 2, `UnitFlags` = 33555200, `MovementType` = 3 WHERE `Entry` = 21946;
-- Path 1 spirals up, path 2 goes west, path 3 goes east; the wait on the last point outlasts the orb
DELETE FROM `creature_movement_template` WHERE `Entry` = 21946;
INSERT INTO `creature_movement_template` (`Entry`, `PathId`, `Point`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `WaitTime`, `ScriptId`, `Comment`) VALUES
(21946, 1, 1, 1915.0005, 5561.6313, 263.29596, 100, 0, 0, NULL),
(21946, 1, 2, 1915.298, 5564.058, 263.29596, 100, 0, 0, NULL),
(21946, 1, 3, 1912.4427, 5564.6694, 263.29596, 100, 0, 0, NULL),
(21946, 1, 4, 1909.3892, 5562.244, 263.29596, 100, 0, 0, NULL),
(21946, 1, 5, 1911.243, 5559.4624, 264.71243, 100, 0, 0, NULL),
(21946, 1, 6, 1916.4978, 5560.901, 265.99017, 100, 0, 0, NULL),
(21946, 1, 7, 1916.2496, 5564.7583, 267.1844, 100, 0, 0, NULL),
(21946, 1, 8, 1911.0273, 5564.292, 269.12872, 100, 0, 0, NULL),
(21946, 1, 9, 1910.6138, 5560.327, 271.29532, 100, 0, 0, NULL),
(21946, 1, 10, 1914.0751, 5558.919, 274.12814, 100, 0, 0, NULL),
(21946, 1, 11, 1916.4935, 5562.782, 276.60007, 100, 0, 0, NULL),
(21946, 1, 12, 1914.4119, 5564.4697, 278.2943, 100, 0, 0, NULL),
(21946, 1, 13, 1910.8477, 5563.9634, 280.82205, 100, 5000, 0, NULL),
(21946, 2, 1, 1907.9176, 5560.473, 263.364, 100, 0, 0, NULL),
(21946, 2, 2, 1899.1174, 5565.2676, 264.03064, 100, 0, 0, NULL),
(21946, 2, 3, 1888.6788, 5574.086, 263.2529, 100, 0, 0, NULL),
(21946, 2, 4, 1881.5251, 5585.5356, 261.86417, 100, 0, 0, NULL),
(21946, 2, 5, 1880.6676, 5595.034, 259.80853, 100, 0, 0, NULL),
(21946, 2, 6, 1874.7656, 5601.9775, 260.69757, 100, 0, 0, NULL),
(21946, 2, 7, 1859.4662, 5605.748, 263.364, 100, 0, 0, NULL),
(21946, 2, 8, 1845.9731, 5608.9824, 270.6695, 100, 0, 0, NULL),
(21946, 2, 9, 1831.7444, 5611.2363, 282.8913, 100, 5000, 0, NULL),
(21946, 3, 1, 1915.9841, 5562.4644, 263.42804, 100, 0, 0, NULL),
(21946, 3, 2, 1922.6892, 5563.006, 264.09457, 100, 0, 0, NULL),
(21946, 3, 3, 1928.2548, 5559.6226, 265.17792, 100, 0, 0, NULL),
(21946, 3, 4, 1937.5494, 5564.761, 265.5379, 100, 0, 0, NULL),
(21946, 3, 5, 1946.4935, 5569.354, 265.39905, 100, 0, 0, NULL),
(21946, 3, 6, 1957.6624, 5567.8755, 263.48248, 100, 0, 0, NULL),
(21946, 3, 7, 1970.4707, 5571.3555, 263.48248, 100, 0, 0, NULL),
(21946, 3, 8, 2010.1217, 5573.5596, 263.48248, 100, 5000, 0, NULL);
DELETE FROM `dbscripts_on_quest_end` WHERE `id` = 10675;
INSERT INTO `dbscripts_on_quest_end` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `buddy_entry`, `search_radius`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `comments`) VALUES
(10675, 0, 0, 10, 21945, 14000, 0, 0, 0, 0, 0, 0, 0, 0, 1913.7036, 5561.1377, 262.78885, 0.38397244, 'Show Them Gnome Mercy!: Toshley - Summon Gnome Spirit'),
(10675, 0, 1, 10, 21945, 14000, 0, 0, 0, 0, 0, 0, 0, 0, 1913.0319, 5561.3486, 262.76773, 0.41887903, 'Show Them Gnome Mercy!: Toshley - Summon Gnome Spirit'),
(10675, 0, 2, 10, 21945, 14000, 0, 0, 0, 0, 0, 0, 0, 0, 1913.5664, 5560.2173, 262.80847, 0.6981317, 'Show Them Gnome Mercy!: Toshley - Summon Gnome Spirit'),
(10675, 1000, 0, 36, 0, 0, 0, 21945, 10, 512, 0, 0, 0, 0, 0, 0, 0, 0, 'Show Them Gnome Mercy!: Gnome Spirit - Face Player'),
(10675, 1000, 1, 36, 0, 0, 0, 21945, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Show Them Gnome Mercy!: Toshley - Face Gnome Spirit'),
(10675, 1000, 2, 0, 0, 0, 0, 21945, 10, 0, 19605, 0, 0, 0, 0, 0, 0, 0, 'Show Them Gnome Mercy!: Gnome Spirit - Say Text'),
(10675, 1000, 3, 1, 1, 0, 0, 21945, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Show Them Gnome Mercy!: Gnome Spirit - Emote Talk'),
(10675, 5000, 0, 1, 10, 0, 0, 21945, 10, 512, 0, 0, 0, 0, 0, 0, 0, 0, 'Show Them Gnome Mercy!: Gnome Spirit - Emote State Dance'),
(10675, 12000, 0, 15, 35426, 0, 0, 21945, 10, 516, 0, 0, 0, 0, 0, 0, 0, 0, 'Show Them Gnome Mercy!: Gnome Spirit - Cast Arcane Explosion Visual'),
(10675, 13000, 0, 10, 21946, 7000, 1, 0, 0, 0, 1, 0, 0, 0, 1913.0591, 5561.3457, 263.0323, 0.54105204, 'Show Them Gnome Mercy!: Toshley - Summon Gnome Spirit Orb (spiral up)'),
(10675, 13000, 1, 10, 21946, 11000, 2, 0, 0, 0, 1, 0, 0, 0, 1913.5573, 5560.2017, 263.05865, 0.6632251, 'Show Them Gnome Mercy!: Toshley - Summon Gnome Spirit Orb (west)'),
(10675, 13000, 2, 10, 21946, 10000, 3, 0, 0, 0, 1, 0, 0, 0, 1913.7344, 5561.1304, 263.0537, 0.40142572, 'Show Them Gnome Mercy!: Toshley - Summon Gnome Spirit Orb (east)'),
(10675, 21000, 0, 36, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Show Them Gnome Mercy!: Toshley - Reset Orientation');
