-- UNIT_FLAG_EVADING_HOME (0x10) is a state: the core sets it while a creature evades home after combat.
-- Evidence found: these templates spawn without it, so it does not belong in creature_template.
UPDATE `creature_template` SET `UnitFlags` = `UnitFlags`&~16 WHERE `Entry` IN (
1713, -- Elder Shadowmaw Panther
2630, -- Earthbind Totem
9297, -- Enraged Wyvern
9526, -- Enraged Gryphon
10038, -- Night Watch Guard
17057, -- Blacktalon the Savage
17587, -- Draenei Youngling
18451, -- Shienor Wing Guard
19581, -- Maddix
22089, -- Toshley Flying Machine
22433, -- Ja'y Nosliw
24175, -- Amani'shi Lookout
24761, -- Brightscale Wyrm
25031, -- Pit Overlord
25545); -- Brightscale Wyrm (1)

-- No proof found for these: changed like the templates above, to revert if one of them turns out to spawn with the flag.
UPDATE `creature_template` SET `UnitFlags` = `UnitFlags`&~16 WHERE `Entry` IN (
1855, -- Tirion Fordring
4789, -- Fallenroot Rogue
10037, -- Lakeshire Guard
23369); -- Whirling Blade

-- creatures found to spawn with UnitFlags|16 on spawn
-- s.11899 Greater Healing Ward 8179 - TotemAI  spawn with unitflags=16
-- s.45145 Venomous Snake 19833 - npc_snakes & Viper 19921 - npc_snake spawn with unitflags=32792

