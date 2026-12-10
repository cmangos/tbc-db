-- R-3D0 21690, Blade's Edge Mountains: when spoken to, plays its alarm, stands up, warns two seconds later, then lies down again after 2 minutes (delay guessed)
-- Fixes cmangos/issues#3220
DELETE FROM `dbscripts_on_gossip` WHERE `id` = 8351;
INSERT INTO `dbscripts_on_gossip` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `buddy_entry`, `search_radius`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `comments`) VALUES
(8351, 0, 0, 16, 5762, 2, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'R-3D0 - Play Sound GnomeAlertBotAggro'),
(8351, 0, 1, 28, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'R-3D0 - Set Stand State to Stand'),
(8351, 2000, 0, 0, 0, 0, 0, 0, 0, 2, 19311, 0, 0, 0, 0, 0, 0, 0, 'R-3D0 - Say Text'),
(8351, 2000, 1, 1, 35, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'R-3D0 - Emote OneShotAttackUnarmed'),
(8351, 120000, 0, 28, 7, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'R-3D0 - Set Stand State to Dead (delay guessed)');
UPDATE `gossip_menu` SET `script_id` = 8351 WHERE `entry` = 8351 AND `text_id` = 10422;
