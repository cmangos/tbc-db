-- q.10830 'Exorcising the Trees'
-- Exorcising the Trees: Force Reaction 38687 makes Raven's Wood Leafbeard 21326 and Raven's Wood Stonebark 21325 neutral
-- It is cast in Raven's Wood 3830 once the quest is rewarded
UPDATE `spell_area` SET `quest_start` = 10830, `quest_start_active` = 0, `quest_end` = 0 WHERE `spell` = 38687 AND `area` = 3830;
