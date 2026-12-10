-- Disenchanting loot of the items whose RequiredDisenchantSkill marks them as disenchantable,
-- with the group of the other items of the same quality, skill and item level
-- Epic item level 105-164, skill 300: 67 (Void Crystal)
UPDATE `item_template` SET `DisenchantID` = 67 WHERE `entry` IN (34228,34231,34232,34241,34242,34247,34329,34331,34333,34335,34336,34337,34340,34341,34343,34344,34355,34372,34374,34376,34378,34427,34430,35514,37597);
-- Ragnaros Core 17982, rare item level 61-65, skill 225: 48 (Large Brilliant Shard)
UPDATE `item_template` SET `DisenchantID` = 48 WHERE `entry` = 17982;
-- Don Carlos' Famous Hat 38506, rare item level 100-117, skill 275: 52 (Large Prismatic Shard)
UPDATE `item_template` SET `DisenchantID` = 52 WHERE `entry` = 38506;
