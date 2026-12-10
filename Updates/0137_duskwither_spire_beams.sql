-- q.8889 'Deactivating the Spire', Power Source Invisible Bunny 17984: the beam bunnies stand still and recast their Green Beam from EventAI (ACID)
-- Fixes cmangos/issues#2871
UPDATE `creature` SET `MovementType` = 0 WHERE `guid` IN (152540, 152541, 152542, 152544, 152545, 152547, 152548, 152550);
DELETE FROM `creature_movement` WHERE `Id` IN (152540, 152541, 152542, 152544, 152545, 152547, 152548, 152550);
DELETE FROM `dbscripts_on_creature_movement` WHERE `id` BETWEEN 1798401 AND 1798403;
