-- Add queued players info to .server info command
UPDATE `mangos_string` SET `content_default`='Online players: %u (max: %u) Queued players: %u (max: %u)' WHERE `entry`=12;

