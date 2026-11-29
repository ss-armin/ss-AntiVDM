Config = {}

-- Language: 'en' (English) or 'fa' (Persian)
Config.Locale = 'en'

-- Is protection ON when the server starts? (admins can change it with /antivdm)
Config.Enabled = true

-- Notification system: 'auto', 'ox_lib', 'qb', 'esx' or 'native'
-- 'auto' finds the right one for your server by itself
Config.Notify = 'auto'

-- Admin command name: /antivdm on | off | status | strikes [id] | reset [id]
Config.Command = 'antivdm'

-- Check GitHub for a newer version when the server starts
Config.VersionCheck = true

---------------------------------------------------------------------
-- PROTECTION: blocks the damage
---------------------------------------------------------------------
Config.Protection = {
    RunOver = true,   -- No damage when someone is run over by a vehicle
    Rammed = false,   -- No damage when someone is rammed by a vehicle
    Interval = 1000,  -- How often (ms) protection is re-applied
}

---------------------------------------------------------------------
-- DETECTION: finds the driver who did the VDM
---------------------------------------------------------------------
Config.Detection = {
    Enabled = true,
    MinSpeed = 20,          -- Hits below this speed (km/h) are ignored (small bumps)
    CountNPCs = false,      -- true = running over NPCs also counts as VDM
    Cooldown = 5,           -- Seconds before the same victim can count again
    NotifyVictim = true,    -- Tell the victim the driver was reported
    -- Vehicle classes that never count (example: 18 = emergency vehicles)
    IgnoredVehicleClasses = {},
}

---------------------------------------------------------------------
-- ZONES: places with their own rule
-- mode = 'off' -> no protection here (race tracks, events...)
-- mode = 'on'  -> always protected here, even if /antivdm off
---------------------------------------------------------------------
Config.ZoneNotify = true -- Show a message when entering / leaving a zone

Config.Zones = {
    -- { name = 'Race Track', coords = vector3(1100.0, 2200.0, 50.0), radius = 150.0, mode = 'off' },
    -- { name = 'Pillbox Hospital', coords = vector3(298.0, -584.0, 43.0), radius = 60.0, mode = 'on' },
}
