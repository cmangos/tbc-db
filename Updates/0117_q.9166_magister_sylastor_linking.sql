-- q.9166 'Deliver the Plans to An'telas': Night Elf Ambushers 16238 summoned on turn-in
-- The Tranquillien Scouts 16242 (152569, 152570) fight them; Magister Sylastor 16237 (86594) stays by the brazier
DELETE FROM `creature_linking` WHERE `guid` IN (152569, 152570) AND `master_guid` = 86594;
