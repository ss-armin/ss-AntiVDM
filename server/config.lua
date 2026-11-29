-- Server-only settings: these are NEVER sent to players
ServerConfig = {}

-- Discord webhook for VDM logs (leave empty to disable)
ServerConfig.Webhook = ''
ServerConfig.WebhookName = 'ss-AntiVDM'

-- Strikes are reset if a player has no VDM for this many minutes
ServerConfig.ResetAfter = 30

-- What happens after X strikes (0 = never)
ServerConfig.AlertAdminsAt = 3 -- Send a message to all online admins
ServerConfig.KickAt = 5        -- Kick the player

-- ACE permissions (add them in server.cfg, see README)
ServerConfig.AdminAce = 'antivdm.admin'   -- Can use /antivdm and receives alerts
ServerConfig.BypassAce = 'antivdm.bypass' -- Never gets strikes (still logged)
