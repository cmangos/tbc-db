-- spell_proc_event was integrated into spell_template
-- https://github.com/cmangos/mangos-tbc/commit/d8d90de1987f79fcd1d9c7926d056c24f5b3433b
-- https://github.com/cmangos/tbc-db/commit/f80ce118fd6e8acd513f01a050b6a5c1c32c2b00
-- delete some leftover data
-- Spell 37195 listed in `spell_proc_event` doesn't have any useful data
-- Spell 32065 listed in `spell_proc_event` doesn't have any useful data
-- Spell 35244 listed in `spell_proc_event` doesn't have any useful data
-- Spell 36659 listed in `spell_proc_event` doesn't have any useful data
DELETE FROM `spell_proc_event` WHERE `entry` IN (37195,32065,35244,36659);

