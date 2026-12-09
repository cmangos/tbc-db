-- q.10446 'The Final Code' (Allerian Stronghold)
-- Turn-in to Jenai Starwhisper 18459: Eckert 21400 and Aeman Brightsong 21397 celebrate, then Jenai yells
UPDATE `quest_template` SET `CompleteScript` = 10446 WHERE `entry` = 10446;
UPDATE `broadcast_text` SET `ChatTypeID` = 1, `EmoteID1` = 0 WHERE `Id` = 19075; -- Rejoice, my friends! $n has saved us from the looming shadow that threatened our very lives!
UPDATE `broadcast_text` SET `ChatTypeID` = 2 WHERE `Id` = 19078; -- %s applauds lightly, smiling.
DELETE FROM `dbscripts_on_quest_end` WHERE `id` = 10446;
INSERT INTO `dbscripts_on_quest_end` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `buddy_entry`, `search_radius`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `comments`) VALUES
(10446, 0, 0, 1, 4, 0, 0, 21400, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Final Code: Eckert - Emote Cheer'),
(10446, 9000, 0, 0, 0, 0, 0, 21400, 50, 0, 19076, 0, 0, 0, 0, 0, 0, 0, 'The Final Code: Eckert - Say Text'),
(10446, 9000, 1, 1, 5, 0, 0, 21400, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Final Code: Eckert - Emote Exclamation'),
(10446, 12000, 0, 1, 4, 0, 0, 21400, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Final Code: Eckert - Emote Cheer'),
(10446, 13000, 0, 0, 0, 0, 0, 21397, 50, 0, 19078, 0, 0, 0, 0, 0, 0, 0, 'The Final Code: Aeman Brightsong - Emote Text'),
(10446, 13000, 1, 1, 21, 0, 0, 21397, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Final Code: Aeman Brightsong - Emote Applaud'),
(10446, 17000, 0, 0, 0, 0, 0, 21397, 50, 0, 19079, 0, 0, 0, 0, 0, 0, 0, 'The Final Code: Aeman Brightsong - Say Text'),
(10446, 17000, 1, 1, 1, 0, 0, 21397, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Final Code: Aeman Brightsong - Emote Talk'),
(10446, 23000, 0, 0, 0, 0, 0, 21400, 50, 0, 19077, 0, 0, 0, 0, 0, 0, 0, 'The Final Code: Eckert - Say Text'),
(10446, 23000, 1, 1, 5, 0, 0, 21400, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Final Code: Eckert - Emote Exclamation'),
(10446, 24000, 0, 0, 0, 0, 0, 0, 0, 0, 19075, 0, 0, 0, 0, 0, 0, 0, 'The Final Code: Jenai Starwhisper - Yell Text'),
(10446, 34000, 0, 1, 16, 0, 0, 21397, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Final Code: Aeman Brightsong - Emote Kneel'),
(10446, 37000, 0, 1, 1, 0, 0, 21397, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'The Final Code: Aeman Brightsong - Emote Talk');
