-- backport fixes

-- fix ahunes chain for midsummer
-- q.11955 `Ahune, the Frost Lord`
UPDATE quest_template SET PrevQuestId = 12012 WHERE entry = 11955;
