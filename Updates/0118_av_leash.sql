-- Alterac Valley: the 61-70 bracket spawns the heroic templates (HeroicEntry), whose leash is the one of their normal template
UPDATE `creature_template` SET `Leash` = 32 WHERE `Entry` IN (22641, 22644); -- Drek'Thar 11946, Vanndar Stormpike 11948
-- Captain Galvangar 11947: evades once about 30 yards from its spawn point (seen evading at 31 and 35 yards, still fighting at 28)
UPDATE `creature_template` SET `Leash` = 30 WHERE `Entry` IN (11947, 22606);
