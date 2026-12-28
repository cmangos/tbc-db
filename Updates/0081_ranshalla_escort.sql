-- Guardians of the Altar 4901 Escort rework

-- Ranshalla - respawn timer 60 seconds (1min)
DELETE FROM creature WHERE guid IN (41759, 180851, 180852, 180853, 180854);
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `spawndist`, `MovementType`) VALUES
(41759, 10300, 1, 1, 5717.88916015625, -4794.96337890625, 778.1470947265625, 1.361356854438781738, 60, 60, 0, 0), -- Ranshalla
(180851, 12116, 1, 0, 5516.393, -4903.2485, 846.2733, 4.82861, 10, 10, 0, 2), -- Priestess of Elune - 0x20566000200BD5000000320000B51FD9
(180852, 12116, 1, 0, 5502.655, -4920.5615, 848.5691, 6.1995, 10, 10, 0, 2), --  Priestess of Elune - 0x20566000200BD5000000320000351FD9
(180853, 12152, 1, 0, 5514.2666, -4917.424, 846.2096, 1.7453, 10, 10, 0, 0), -- Voice of Elune -- 0x20566000200BDE000000320000351FD9
(180854, 12140, 1, 0, 5499.5967, -4904.0845, 850.4967, 5.566905, 10, 10, 0, 2); -- Guardian of Elune 0x20566000200BDB000000320000352017

-- Gameobject Spawns
DELETE FROM `gameobject` WHERE `id` IN (177415, 177418, 177419, 177414, 177486, 177416);
DELETE FROM `gameobject` WHERE `guid` BETWEEN 180857 AND 180868;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecsmin`, `spawntimesecsmax`) VALUES
(180857, 177415, 1, 1, 5514.62548828125, -4915.22216796875, 846.2979736328125, 2.914689540863037109, 0, 0, 0.993571281433105468, 0.113208353519439697, -124, -124), -- Light of Elune 0x2C56600020AD41C00000320000B51FD4
(180858, 177415, 1, 1, 5511.89453125, -4918.361328125, 846.4613037109375, 5.078907966613769531, 0, 0, -0.56640625, 0.824126183986663818, -124, -124), -- Light of Elune 0x2C56600020AD41C00000320000351FD4
(180859, 177418, 1, 1, 5511.228515625, -4915.28271484375, 847.0504150390625, 4.084071159362792968, 0, 0, -0.8910064697265625, 0.453990638256072998, -126, -126), -- Light of Elune (LARGE) 0x2C56600020AD42800000320000351FD4
(180860, 177419, 1, 1, 5504.7158203125, -4907.6220703125, 849.1397705078125, 3.612837791442871093, 0, 0, -0.97236919403076171, 0.233448356389999389, -126, -126), -- Light of Elune (SMALL) 0x2C56600020AD42C00000320001B51FD4
(180861, 177419, 1, 1, 5517.59521484375, -4901.65966796875, 845.94830322265625, 2.321286916732788085, 0, 0, 0.917059898376464843, 0.398749500513076782, -126, -126), -- Light of Elune (SMALL) 0x2C56600020AD42C00000320000B51FD4
(180862, 177419, 1, 1, 5527.2578125, -4912.57666015625, 843.405517578125, 1.692969322204589843, 0, 0, 0.748955726623535156, 0.662620067596435546, -126, -126), -- Light of Elune (SMALL) 0x2C56600020AD42C00000320002B51FD4
(180863, 177419, 1, 1, 5522.45849609375, -4927.1669921875, 842.97723388671875, 0.994837164878845214, 0, 0, 0.477158546447753906, 0.878817260265350341, -126, -126), -- Light of Elune (SMALL) 0x2C56600020AD42C00000320000351FD4
(180864, 177419, 1, 1, 5508.00439453125, -4931.30322265625, 846.03106689453125, 0.314158439636230468, 0, 0, 0.156434059143066406, 0.987688362598419189, -126, -126), -- Light of Elune (SMALL) 0x2C56600020AD42C00000320000351FD4
(180865, 177419, 1, 1, 5498.32275390625, -4920.9716796875, 849.678955078125, 5.742135047912597656, 0, 0, -0.26723766326904296, 0.96363067626953125, -126, -126), -- Light of Elune (SMALL) 0x2C56600020AD42C00000320001351FD4

(180866, 177414, 1, 1, 5514.45068359375, -4917.48974609375, 847.35675048828125, 1.099556446075439453, 0, 0, 0.522498130798339843, 0.852640450000762939, -90, -90), -- Gem of Elune 0x2C56600020AD41800000320000351FF6
(180867, 177486, 1, 1, 5514.171875, -4917.208984375, 846.1754150390625, 6.265733242034912109, 0, 0, -0.00872611999511718, 0.999961912631988525, -88, -88), -- Aura of Elune (LARGE) 0x2C56600020AD53800000320000351FF6
(180868, 177416, 1, 1, 5514.30859375, -4917.431640625, 846.11651611328125, 4.729844093322753906, 0, 0, -0.70090866088867187, 0.713251054286956787, -88, -88); -- Aura of Elune (SMALL) 0x2C56600020AD42000000320000351FF6

DELETE FROM creature_movement WHERE id IN (180851, 180852, 180854);
INSERT INTO `creature_movement` (`id`, `point`, `PositionX`, `PositionY`, `PositionZ`, `orientation`, `waittime`, `ScriptId`) VALUES
(180851, 1, 5516.393, -4903.2485, 846.2733, 100, 10, 9),
(180851, 2, 5517.924, -4913.218, 845.6942, 5.026548, 1000, 1211601),
(180851, 3, 5517.65, -4918.414, 845.2949, 5.113814, 1000, 1211603),
(180851, 4, 5515.9067, -4902.117, 846.37787, 100, 100000, 0),

(180852, 1, 5502.655, -4920.5615, 848.5691, 100, 10, 9),
(180852, 2, 5510.303, -4921.1772, 846.34644, 6.056292, 1000, 1211602),
(180852, 3, 5514.29, -4920.211, 845.7125, 100, 1000, 1211604),
(180852, 4, 5495.567, -4921.987, 850.6061, 100, 100000, 0),

(180854, 1, 5499.5967, -4904.0845, 850.4967, 100, 10, 9),
(180854, 2, 5511.6, -4914.9033, 846.99414, 5.538242, 1000, 1214001),
(180854, 3, 5499.252, -4903.9004, 850.4692, 2.42046570, 3000, 1214002);

-- Base Stats
-- Object Guid: Full: 0x20566000200A0F0000003200003391DA Creature/0 R5528/S50 Map: 1 Entry: 10300 Low: 3379674
-- WalkSpeed: 2.5
-- RunSpeed: 8
-- UnitClass 1
-- AttackRoundBaseTime: 2000
-- EntryID: 10300
-- Health: 3876
-- MaxHealth: 3876
-- MinDamage: 107.914031982421875
-- MaxDamage: 124.2123870849609375
-- MinOffHandDamage: 53.9570159912109375
-- MaxOffHandDamage: 62.10619354248046875
-- [0] Resistances: 3435
UPDATE creature_template SET MinLevel = 58, MaxLevel = 58, UnitClass = 1, SpeedWalk = 1, SpeedRun = 1.14286, MeleeBaseAttackTime = 2000, DamageMultiplier = 1.652, DamageVariance = 0.1853, MinMeleeDmg = 107.914031982421875, MaxMeleeDmg = 124.2123870849609375 WHERE entry = 10300;

DELETE FROM `string_id` WHERE `Id` IN (18016, 18018);
INSERT INTO `string_id` (`Id`, `Name`) VALUES
(18016, 'RANSHALLA_EVENT_NPCS'),
(18018, 'RANSHALLA_EVENT_GOBJECTS');

DELETE FROM spawn_group WHERE Id IN (18015, 18016, 18017);
INSERT INTO `spawn_group` (`Id`, `Name`, `Type`, `MaxCount`, `WorldState`, `Flags`, `StringId`) VALUES
(18015, 'Winterspring - Ranshalla', 0, 1, 0, 0, 0),
(18016, 'Winterspring - Priestess of Elune', 0, 0, 0, 0, 18016),
(18017, 'Winterspring - Guardian of Elune', 0, 0, 0, 0, 18016),
(18018, 'Winterspring - Ranshalla - GameObjects', 1, 0, 0, 0, 18018);

DELETE FROM spawn_group_spawn WHERE Id IN (18015, 18016, 18017);
INSERT INTO `spawn_group_spawn` (`Id`, `Guid`, `SlotId`, `Chance`) VALUES
(18015, 41759, -1, 0), -- Ranshalla
(18016, 180851, -1, 0), -- Priestess of Elune
(18016, 180852, -1, 0), -- Priestess of Elune
(18016, 180853, -1, 0), -- Voice of Elune
(18017, 180854, -1, 0), -- Guardian of Elune

(18018, 180857, -1, 0), -- Light of Elune
(18018, 180858, -1, 0), -- Light of Elune
(18018, 180859, -1, 0), -- Light of Elune (LARGE)
(18018, 180860, -1, 0), -- Light of Elune (SMALL)
(18018, 180861, -1, 0), -- Light of Elune (SMALL)
(18018, 180862, -1, 0), -- Light of Elune (SMALL)
(18018, 180863, -1, 0), -- Light of Elune (SMALL)
(18018, 180864, -1, 0), -- Light of Elune (SMALL)
(18018, 180865, -1, 0), -- Light of Elune (SMALL)
(18018, 180866, -1, 0), -- Gem of Elune
(18018, 180867, -1, 0), -- Aura of Elune (LARGE)
(18018, 180868, -1, 0); -- Aura of Elune (SMALL)

DELETE FROM waypoint_path_name WHERE PathId IN (18015);
INSERT INTO `waypoint_path_name` (`PathId`, `Name`) VALUES
(18015, 'Winterspring - Ranshalla - Escort Path');

DELETE FROM waypoint_path WHERE PathId = 18015;
INSERT INTO `waypoint_path` (`PathId`, `Point`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `WaitTime`, `ScriptId`, `Comment`) VALUES
(18015, 1, 5717.889, -4794.9634, 778.1471, 100, 1, 1030001, 'Ranshalla Escort - Say Text'),
(18015, 2, 5729.789, -4833.9536, 777.457, 100, 3000, 1030002, 'Ranshalla Escort - Say Text'), --  07:25:40.581
(18015, 3, 5723.84, -4842.889, 780.5812, 100, 0, 0, NULL),
(18015, 4, 5716.496, -4874.0137, 790.88556, 100, 0, 0, NULL),
(18015, 5, 5699.865, -4902.4707, 800.2544, 100, 0, 0, NULL),
(18015, 6, 5681.1016, -4919.768, 802.8999, 100, 0, 0, NULL),
(18015, 7, 5669.9165, -4923.2183, 804.96924, 100, 0, 0, NULL),
(18015, 8, 5633.237, -4893.8813, 805.2333, 2.509654, 1000, 1030003, 'Ranshalla Escort - First Torch'),
(18015, 9, 5665.3193, -4923.386, 804.88086, 100, 0, 0, NULL),
(18015, 10, 5686.8706, -4947.2827, 803.4404, 100, 0, 0, NULL),
(18015, 11, 5711.787, -4972.9023, 807.2049, 100, 0, 0, NULL),
(18015, 12, 5727.8213, -4985.195, 810.21954, 100, 0, 0, NULL),
(18015, 13, 5764.076, -4993.596, 809.3912, 6.05543, 1000, 1030003, 'Ranshalla Escort - 2nd Torch'),
(18015, 14, 5730.819, -4985.0444, 810.39905, 100, 0, 0, NULL),
(18015, 15, 5708.927, -4987.612, 808.15216, 100, 0, 0, NULL),
(18015, 16, 5696.6284, -4992.9946, 807.54065, 100, 0, 0, NULL),
(18015, 17, 5686.079, -5005.7734, 807.0576, 100, 0, 0, NULL),
(18015, 18, 5693.728, -5052.5444, 807.77936, 4.9268, 1000, 1030003, 'Ranshalla Escort - 3rd Torch'),
(18015, 19, 5688.2, -5019.6016, 808.4963, 100, 0, 0, NULL),
(18015, 20, 5673.764, -5007.723, 807.1813, 100, 0, 0, NULL),
(18015, 21, 5663.549, -5004.3936, 807.50684, 100, 0, 0, NULL),
(18015, 22, 5644.4907, -5006.1445, 808.6075, 100, 0, 0, NULL),
(18015, 23, 5612.0386, -5025.552, 808.2552, 3.68076, 1000, 1030003, 'Ranshalla Escort - 4th Torch'),

(18015, 24, 5639.426, -5007.763, 809.1807, 100, 0, 0, NULL),
(18015, 25, 5649.625, -4992.5757, 808.0267, 100, 0, 0, NULL),
(18015, 26, 5648.131, -4980.4834, 808.19525, 100, 0, 0, NULL),
(18015, 27, 5638.9585, -4964.361, 808.5469, 100, 0, 0, NULL),
(18015, 28, 5615.0537, -4944.925, 814.0434, 100, 0, 0, NULL),
(18015, 29, 5589.806, -4936.91, 825.282, 100, 0, 0, NULL),
(18015, 30, 5557.243, -4937.205, 834.35657, 100, 0, 0, NULL),
(18015, 31, 5532.0703, -4942.9443, 840.00073, 100, 0, 0, NULL),
(18015, 32, 5509.724, -4949.567, 849.5799, 100, 0, 0, NULL),
(18015, 33, 5490.59, -4957.9346, 851.65625, 100, 0, 0, NULL),
(18015, 34, 5469.0645, -4979.1533, 850.7756, 3.919811, 1000, 1030003, 'Ranshalla Escort - 5th Torch'),

(18015, 35, 5495.403, -4951.8037, 851.4782, 100, 0, 0, NULL),
(18015, 36, 5507.118, -4937.154, 847.21783, 100, 0, 0, NULL),
(18015, 37, 5518.4873, -4921.869, 844.5697, 100, 7000, 1030004, 'Ranshalla Escort - Altar 1'),
(18015, 38, 5517.0596, -4912.617, 845.91266, 100, 0, 0, NULL),
(18015, 39, 5510.099, -4913.628, 847.4784, 100, 1000, 1030005, 'Ranshalla Escort - End RP 1'),
(18015, 40, 5510.375, -4922.524, 846.06055, 100, 0, 0, NULL),
(18015, 41, 5517.2734, -4922.3857, 844.69763, 0, 3000, 0, 'Ranshalla Escort - Delay'),
(18015, 42, 5517.2734, -4922.3857, 844.69763, 2.40855, 1000, 1030006, 'Ranshalla Escort - End RP 2'),
(18015, 43, 5517.2734, -4922.3857, 844.69763, 100, 1000, 1030007, 'Ranshalla Escort - Delay'),
(18015, 44, 5517.2734, -4922.3857, 844.69763, 100, 1000, 0, 'Ranshalla Escort - Core Part');

DELETE FROM dbscripts_on_creature_movement WHERE id IN (1030001, 1030002, 1030003, 1030004, 1030005, 1030006, 1030007, 1211601, 1211602, 1211603, 1211604, 1214001, 1214002);
INSERT INTO `dbscripts_on_creature_movement` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `buddy_entry`, `search_radius`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `comments`) VALUES
(1030001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7365, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Say Text'),
(1030002, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7375, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Say Text'),
-- Torch RP
(1030003, 0, 0, 32, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Pause Waypoints'),
(1030003, 0, 1, 0, 1030001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Say  RandomText'),
(1030003, 0, 2, 0, 0, 0, 0, 0, 0, 0, 7467, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Say Emoted Text'),
(1030003, 0, 3, 15, 18953, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Cast Ranshalla Waiting'),
-- Altar RP 1
(1030004, 0, 0, 32, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Pause Waypoints'),
(1030004, 0, 1, 0, 0, 0, 0, 0, 0, 0, 7385, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Say Text'),
(1030004, 4000, 0, 0, 0, 0, 0, 0, 0, 0, 7386, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Say Text'), -- 07:33:28.038
(1030004, 7000, 0, 36, 0, 0, 0, 177404, 20, 1025, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Face Altar of Elune'),  -- 07:33:31.177
(1030004, 7000, 1, 0, 1030001, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Say  RandomText'), -- 07:33:31.278
(1030004, 7000, 2, 0, 0, 0, 0, 0, 0, 0, 7467, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Say Emoted Text'),
(1030004, 7000, 3, 27, 8, 0, 0, 177404, 10, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Change Altar of Elune Interact Flag'),
(1030004, 7000, 4, 15, 18953, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Cast Ranshalla Waiting'),
-- End RP 1
(1030005, 0, 0, 32, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Pause Waypoints'),
(1030005, 0, 1, 36, 0, 0, 0, 177404, 20, 1025, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Face Altar of Elune'), -- 07:33:52.265
(1030005, 1000, 0, 9, 180857, 124, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Respawn Light of Elune'), -- 07:33:53.071
(1030005, 1000, 1, 9, 180858, 124, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Respawn Light of Elune'), -- 07:33:53.071
(1030005, 1000, 2, 9, 180859, 126, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Respawn Light of Elune (LARGE)'),
(1030005, 1000, 3, 9, 180860, 126, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Respawn Light of Elune (SMALL)'),
(1030005, 1000, 4, 9, 180861, 126, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Respawn Light of Elune (SMALL)'),
(1030005, 1000, 5, 9, 180862, 126, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Respawn Light of Elune (SMALL)'),
(1030005, 1000, 6, 9, 180863, 126, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Respawn Light of Elune (SMALL)'),
(1030005, 1000, 7, 9, 180864, 126, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Respawn Light of Elune (SMALL)'),
(1030005, 1000, 8, 9, 180865, 126, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Respawn Light of Elune (SMALL)'),
(1030005, 5000, 0, 0, 0, 0, 0, 0, 0, 0, 7388, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Say Text'), -- 07:33:57.235 
(1030005, 5000, 1, 58, 18016, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Spawn Priestess of Elune'),
(1030005, 15000, 1, 0, 0, 0, 0, 0, 0, 0, 7391, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Say Text'), -- 07:34:07.364
(1030005, 19000, 1, 0, 0, 0, 0, 0, 0, 0, 7392, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Say Text'),-- 07:34:11.833
(1030005, 20000, 0, 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - UnPause Waypoints'),-- 07:34:12.062

(1030006, 0, 0, 32, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Pause Waypoints'),
(1030006, 0, 0, 0, 0, 0, 0, 12116, 180852, 16, 7394, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Priestess of Elune - Say Text'), -- 07:34:21.461 
(1030006, 6000, 8, 9, 180866, 90, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Respawn Gem of Elune'), -- 07:34:27.127
(1030006, 6000, 8, 9, 180867, 88, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Respawn Aura of Elune (LARGE)'),
(1030006, 6000, 8, 9, 180868, 88, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Respawn Aura of Elune (SMALL)'),
(1030006, 10000, 0, 3, 0, 0, 0, 12116, 180851, 16, 0, 0, 0, 0, 0, 0, 0, 3.909537, 'Ranshalla - Priestess of Elune - Change orientation'),
(1030006, 10000, 1, 0, 0, 0, 0, 12116, 180851, 16, 7413, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Priestess of Elune - Say Text'), -- 07:34:31.291 Look above you; thara dormil dorah... 
(1030006, 15000, 0, 32, 0, 0, 0, 12116, 180851, 16, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Priestess of Elune - Unpause Waypoints'), -- 07:34:36.045

(1030007, 0, 0, 32, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Pause Waypoints'), -- 07:35:47.508
(1030007, 5000, 0, 18, 0, 0, 0, 12152, 20, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Despawn Voice of Elune'), -- 07:35:52.675
-- 07:35:55.912 Despawn of NPCs and Objects
-- [0] Flags: 17
-- [0] State: 1
-- (1030004, 10000, 3, 27, 8, 0, 0, 177404, 10, 1024, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Change Altar of Elune Interact Flag'), --  07:35:57.129 more despawning
-- 07:35:57.320 [0] Flags: 16
(1030007, 15000, 0, 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - UnPause Waypoints'), -- 07:36:02.00

(1211601, 0, 0, 32, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Pause Waypoints'),
(1211601, 0, 1, 0, 0, 0, 0, 0, 0, 0, 7389, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Say Text'),

(1211602, 0, 0, 32, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Pause Waypoints'),
(1211602, 0, 1, 0, 0, 0, 0, 0, 0, 0, 7390, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Say Text'), -- 07:34:02.103
(1211602, 14000, 1, 0, 0, 0, 0, 0, 0, 0, 7393, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Say Text'), -- 07:34:16.697 

(1211603, 0, 0, 32, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Pause Waypoints'),
(1211603, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7414, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Say Text'),
(1211603, 5000, 0, 0, 0, 0, 0, 0, 0, 0, 7415, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Say Text'),
(1211603, 10000, 0, 0, 0, 0, 0, 0, 0, 0, 7417, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Say Text'), -- 07:34:49.125
(1211603, 14000, 0, 0, 0, 0, 0, 0, 0, 0, 7418, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Say Text'), -- 07:34:53.994
(1211603, 20000, 1, 58, 18017, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Spawn Guardian of Elune'), -- 07:34:59.571

(1211604, 0, 0, 32, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Pause Waypoints'),
(1211604, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7422, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Say Text'), -- 07:35:23.186
(1211604, 3000, 0, 0, 0, 0, 0, 0, 0, 0, 7424, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Say Text'), -- 07:35:26.424
(1211604, 11000, 0, 0, 0, 0, 0, 12116, 180851, 16, 7427, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Say Text'), -- 07:35:34.535
(1211604, 16000, 0, 1, 53, 0, 0, 12140, 180854, 16, 0, 0, 0, 0, 0, 0, 0, 0, 'Guardian of Elune - Emote OneShotBattleRoar'), -- 07:35:39.299
(1211604, 16000, 1, 0, 0, 0, 0, 12116, 180851, 16, 7428, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Say Text'),
(1211604, 19000, 0, 32, 0, 0, 0, 12140, 180854, 16, 0, 0, 0, 0, 0, 0, 0, 0, 'Guardian of Elune - Unpause Waypoints'), --  07:35:42.942 
(1211604, 22000, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6.056292, 'Priestess of Elune - Change Orientation'), -- 07:35:44.160
(1211604, 22000, 1, 1, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Emote OneShotBow'),
(1211604, 22000, 0, 3, 0, 0, 0, 12116, 180851, 16, 0, 0, 0, 0, 0, 0, 0, 4.6949357, 'Priestess of Elune - Change Orientation'),
(1211604, 22000, 1, 1, 2, 0, 0, 12116, 180851, 16, 0, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Emote OneShotBow'),

(1211604, 23000, 0, 32, 0, 0, 0, 12116, 180851, 16, 0, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Unpause Waypoints'),
(1211604, 23000, 1, 0, 0, 0, 0, 12116, 180851, 16, 7431, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Say Text'),
(1211604, 27000, 0, 0, 0, 0, 0, 0, 0, 0, 7432, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Say Text'), -- 07:35:47.508
(1211604, 27000, 2, 32, 0, 0, 0, 10300, 41759, 16, 0, 0, 0, 0, 0, 0, 0, 0, 'Ranshalla - Unpause Waypoints'),
(1211604, 27000, 1, 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Unpause Waypoints'),

(1214001, 0, 0, 32, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Guardian of Elune - Pause Waypoints'),
(1214001, 6000, 0, 36, 0, 0, 0, 12116, 180852, 19, 0, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Face Guardian of Elune'), -- 07:35:13.362
(1214001, 6000, 1, 0, 0, 0, 0, 12116, 180852, 16, 7419, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Say Text'),
(1214001, 6000, 2, 0, 0, 0, 0, 12152, 180853, 16, 7416, 0, 0, 0, 0, 0, 0, 0, 'Voice of Elune - Say Text'),
(1214001, 12000, 0, 32, 0, 0, 0, 12116, 180852, 16, 0, 0, 0, 0, 0, 0, 0, 0, 'Priestess of Elune - Unpause Waypoints'),  -- 07:35:19.846
(1214001, 13000, 0, 15, 18994, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Guadian of Elune - Cast Ranshalla - Bind Wildkin'), -- 07:35:20.248
 
(1214002, 0, 0, 15, 18994, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Guadian of Elune - Cast Ranshalla - Bind Wildkin'), 
(1214002, 1000, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Guadian of Elune - Force Despawn');

DELETE FROM `dbscript_random_templates` WHERE `id` = 1030001;
INSERT INTO `dbscript_random_templates` (`id`, `type`, `target_id`, `chance`, `comments`) VALUES
(1030001, 0, 7378, 0, 'Ranshalla - Escort - Text 1'),
(1030001, 0, 7379, 0, 'Ranshalla - Escort - Text 2'),
(1030001, 0, 7380, 0, 'Ranshalla - Escort - Text 3');

-- Emoted Text
UPDATE broadcast_text SET ChatTypeId = 2 WHERE Id = 7467;

-- [3] UpdateType: CreateObject1
-- [3] Object Guid: Full: 0x2C56600020AD42400000320001B391DA GameObject/0 R5528/S50 Map: 1 Entry: 177417 Low: 28545498
-- [3] Flags: 0
-- Fire of Elune always has Flag 0 and can be used even if Escort is not started
UPDATE gameobject_template SET Flags = 0 WHERE entry = 177417;
