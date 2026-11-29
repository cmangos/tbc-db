-- Delete spell_affect for s.28831 Plagueheart Raiment 2Set
-- https://www.wowhead.com/classic/item-set=529/plagueheart-raiment
-- https://github.com/cmangos/issues/issues/3941#issuecomment-2999968984
-- https://www.wowhead.com/spell=28831/vampirism#comments:id=257809:reply=41886

-- Followup for https://github.com/cmangos/mangos-tbc/commit/d4c4cef7809c987b85fba66eca13b4d28e5543ec
-- Spell 28831 listed in `spell_affect` have redundant (same with EffectItemType1) data for effect index (0) and not needed, skipped.
DELETE FROM `spell_affect` WHERE `entry` = 28831;

