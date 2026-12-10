-- The Horseman's Reins 37012: casts Headless Horseman's Mount 48025 on use and is kept, like Magic Broom 37011, instead of teaching it (item data of TBC Classic, guessed for 2.4.3)
-- Fixes cmangos/issues#2925
UPDATE `item_template` SET
`spellid_1` = 48025, `spelltrigger_1` = 0, `spellcharges_1` = 0, `spellcooldown_1` = -1, `spellcategory_1` = 330, `spellcategorycooldown_1` = 3000,
`spellid_2` = 0, `spelltrigger_2` = 0, `spellcharges_2` = 0, `spellcooldown_2` = -1, `spellcategory_2` = 0, `spellcategorycooldown_2` = -1
WHERE `entry` = 37012;
