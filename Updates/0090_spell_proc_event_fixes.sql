-- also applies to wotlk
UPDATE spell_proc_event SET SpellFamilyName=0 WHERE entry IN(27774); -- its marked as paladin spell, only check schoolmask
UPDATE spell_proc_event SET SpellFamilyName=0 WHERE entry IN(26119); -- has paladin mask but is shaman spell and spell already has correct one

-- now merged into the core
UPDATE spell_proc_event SET SpellFamilyMask0=0,SpellFamilyMask1=0,SpellFamilyMask2=0,procFlags=0 WHERE procFlags > 0 OR SpellFamilyMask0 > 0 OR SpellFamilyMask1 > 0 OR SpellFamilyMask2 > 0;
DELETE FROM spell_proc_event WHERE entry IN(19228); -- Improved Wing Clip: a SchoolMask in the row makes the core skip the class mask of its spell data (Wing Clip)

