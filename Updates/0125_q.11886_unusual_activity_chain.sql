-- Midsummer Fire Festival: q.11886 'Unusual Activity', q.11891 'An Innocent Disguise', q.12012 'Inform the Elder', q.11955 'Ahune, the Frost Lord'
-- Earthen Ring Elder 26221 gives 11886 and the Totemic Beacon 35828, which calls the Earthen Ring Guide 25324.
-- The guide takes the Twilight Correspondence 35277, gives and ends 11891 (Orb of the Crawler 35237) and gives 12012.
-- The elder ends 12012, takes the beacon back and gives 11955, ended by Numa Cloudsister 25710 in the Slave Pens.
-- Items and quest givers guessed from the quest texts and the WotLK quest data
UPDATE `quest_template` SET `SrcItemId` = 35828, `SrcItemCount` = 1, `ReqItemId1` = 35277, `ReqItemCount1` = 1 WHERE `entry` = 11886;
UPDATE `quest_template` SET `PrevQuestId` = 11886, `SrcItemId` = 35237, `SrcItemCount` = 1, `ReqItemId1` = 35237, `ReqItemCount1` = 1 WHERE `entry` = 11891;
UPDATE `quest_template` SET `PrevQuestId` = 11891, `ReqSourceId1` = 35828, `ReqSourceCount1` = 1 WHERE `entry` = 12012;

DELETE FROM `creature_questrelation` WHERE `quest` IN (11891, 12012, 11955);
INSERT INTO `creature_questrelation` (`id`, `quest`) VALUES
(25324, 11891), -- Earthen Ring Guide
(25324, 12012), -- Earthen Ring Guide
(26221, 11955); -- Earthen Ring Elder

DELETE FROM `creature_involvedrelation` WHERE `quest` IN (11886, 11891, 12012, 11955);
INSERT INTO `creature_involvedrelation` (`id`, `quest`) VALUES
(25324, 11886), -- Earthen Ring Guide
(25324, 11891), -- Earthen Ring Guide
(26221, 12012), -- Earthen Ring Elder
(25710, 11955); -- Numa Cloudsister
