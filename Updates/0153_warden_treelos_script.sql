-- Warden Treelos 18424, Cenarion Thicket: form changes, Moonfire on a Vicious Teromoth after quest 9951 is taken - Moonfire delay, range and second line guessed
-- Fixes cmangos/issues#3211
-- Out of combat, Treelos takes Cat Form, Bear Form or no form at random (EventAI 1842401, random template 1842401).
-- A player who talks to Treelos stops the walk for 60 seconds; 41 seconds after quest 9951 is taken, Treelos drops any
-- form, turns to the nearest Vicious Teromoth 18437, kills it with Moonfire 32373 and laughs.
UPDATE `creature_template` SET `AIName` = 'EventAI', `InteractionPauseTimer` = 60000 WHERE `entry` = 18424;

-- The Cat Form and Bear Form scripts end when Treelos already has that form
DELETE FROM `conditions` WHERE `condition_entry` IN (28023, 28024);
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`, `comments`) VALUES
(28023, 1, 32356, 0, 0, 0, 2, 'Source of Condition Has Aura: 32356, EffectIndex: 0'),
(28024, 1, 32357, 0, 0, 0, 2, 'Source of Condition Has Aura: 32357, EffectIndex: 0');

DELETE FROM `dbscript_random_templates` WHERE `id` = 1842401;
INSERT INTO `dbscript_random_templates` (`id`, `type`, `target_id`, `chance`, `comments`) VALUES
(1842401, 1, 1842401, 0, 'Warden Treelos 18424 - Random Form - Cat Form'),
(1842401, 1, 1842402, 0, 'Warden Treelos 18424 - Random Form - Bear Form'),
(1842401, 1, 1842403, 0, 'Warden Treelos 18424 - Random Form - Own Form');

DELETE FROM `dbscripts_on_relay` WHERE `id` BETWEEN 1842401 AND 1842404;
INSERT INTO `dbscripts_on_relay` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `buddy_entry`, `search_radius`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `datafloat`, `x`, `y`, `z`, `o`, `speed`, `condition_id`, `comments`) VALUES
(1842401, 0, 0, 34, 28023, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Terminate Script if in Cat Form'),
(1842401, 0, 1, 14, 32357, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Remove Bear Form'),
(1842401, 0, 2, 15, 32356, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Cast Cat Form'),
(1842401, 0, 3, 15, 24900, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Cast Heart of the Wild Cat Effect'),
(1842402, 0, 0, 34, 28024, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Terminate Script if in Bear Form'),
(1842402, 0, 1, 14, 32356, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Remove Cat Form'),
(1842402, 0, 2, 14, 24900, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Remove Heart of the Wild Cat Effect'),
(1842402, 0, 3, 15, 32357, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Cast Bear Form'),
(1842403, 0, 0, 14, 32356, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Remove Cat Form'),
(1842403, 0, 1, 14, 24900, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Remove Heart of the Wild Cat Effect'),
(1842403, 0, 2, 14, 32357, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Remove Bear Form'),
-- Moonfire: each step first ends the script if no Vicious Teromoth is alive within 40 yards
(1842404, 0, 0, 31, 18437, 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Terminate Script if no Vicious Teromoth nearby'),
(1842404, 0, 1, 14, 32356, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Remove Cat Form'),
(1842404, 0, 2, 14, 24900, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Remove Heart of the Wild Cat Effect'),
(1842404, 0, 3, 14, 32357, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Remove Bear Form'),
(1842404, 2000, 0, 31, 18437, 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Terminate Script if no Vicious Teromoth nearby'),
(1842404, 2000, 1, 36, 0, 0, 0, 18437, 40, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Face Vicious Teromoth'),
(1842404, 3000, 0, 31, 18437, 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Terminate Script if no Vicious Teromoth nearby'),
(1842404, 3000, 1, 14, 32356, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Remove Cat Form'),
(1842404, 3000, 2, 14, 24900, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Remove Heart of the Wild Cat Effect'),
(1842404, 3000, 3, 14, 32357, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Remove Bear Form'),
(1842404, 3000, 4, 0, 0, 0, 0, 0, 0, 0, 15451, 15418, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Say'),
(1842404, 3000, 5, 15, 32373, 0, 0, 18437, 40, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Cast Moonfire on Vicious Teromoth'),
(1842404, 7000, 0, 1, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Emote Laugh');

-- q.9951 'It's Watching You!': the relay runs on Treelos (spawn 65811), also when the quest is shared by a player
UPDATE `quest_template` SET `StartScript` = 9951 WHERE `entry` = 9951;
DELETE FROM `dbscripts_on_quest_start` WHERE `id` = 9951;
INSERT INTO `dbscripts_on_quest_start` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `buddy_entry`, `search_radius`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `datafloat`, `x`, `y`, `z`, `o`, `speed`, `condition_id`, `comments`) VALUES
(9951, 41000, 0, 45, 1842404, 0, 0, 18424, 65811, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'Warden Treelos - Start Relay Script (Moonfire on Vicious Teromoth)');
