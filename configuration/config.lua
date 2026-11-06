Config = {}

-- How fast GTA heals a hurt player by itself. 0.0 turns it off, 0.5 is half GTA's speed, 1.0 is GTA's
-- normal speed and 2.0 twice as fast.
Config.RegenSpeed = 0.0

-- How far it heals them, as a share of full health: 0.5 (GTA's normal) is half, 1.0 all the way.
-- Only matters when Config.RegenSpeed is above 0.0.
Config.RegenUpTo = 0.5

-- How often, in seconds, the settings are applied again. GTA resets the speed when a player respawns or
-- changes model.
Config.ReapplySeconds = 1.0

-- Update checks are controlled in server.cfg for every Pigeon Studios resource at once:
--     set pigeon_update_check "on"      (default)  |  "quiet"  |  "off"
