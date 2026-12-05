-- Coilskar General 22873, Free Friend 40081: the texts it yells at the freed ally (20837 is already a yell, 20840 is unused)
-- Part of cmangos/issues#4140
UPDATE `broadcast_text` SET `ChatTypeID` = 1 WHERE `Id` IN (20833, 20834, 20835, 20836, 20838, 20839);
