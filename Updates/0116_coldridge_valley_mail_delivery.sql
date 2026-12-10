-- ID 233 Coldridge Valley Mail Delivery (p.1) - opens only when the intro quest is finished (ID 179 Dwarven Outfitters)
UPDATE quest_template SET PrevQuestId = 179 WHERE entry = 233;
