-- Tome of Conjure Mana Gem II 8840 (common book) and Philosopher's Stone 9149: not disenchantable
UPDATE `item_template` SET `RequiredDisenchantSkill` = -1 WHERE `entry` IN (8840,9149);
