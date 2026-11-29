<div align="center">

# 🚗 ss-AntiVDM

**Complete Anti Vehicle Deathmatch (VDM) system for FiveM**

Block run-over damage, catch the driver, log it to Discord and punish repeat offenders — on any server.

![FiveM](https://img.shields.io/badge/FiveM-Resource-F40552?style=for-the-badge&logo=fivem&logoColor=white)
![Lua](https://img.shields.io/badge/Lua-5.4-2C2D72?style=for-the-badge&logo=lua&logoColor=white)
![All Frameworks](https://img.shields.io/badge/Works_with-ALL_Frameworks-00B894?style=for-the-badge)
![Version](https://img.shields.io/badge/Version-2.0.0-blue?style=for-the-badge)
![Stars](https://img.shields.io/github/stars/ss-armin/ss-AntiVDM?style=for-the-badge&color=F1C40F)

</div>

---

## ✅ Works With Every Framework

> **Whatever framework your server uses — it works.** No setup, no editing, nothing to choose.

| Your server uses... | Does it work? |
|---|:---:|
| QBCore | ✅ Yes |
| Qbox | ✅ Yes |
| ESX (Legacy & older versions) | ✅ Yes |
| ox_core | ✅ Yes |
| vRP | ✅ Yes |
| ND Core | ✅ Yes |
| No framework at all | ✅ Yes |

> 💡 **There is no framework setting.** Just install it and start it — that's it.
> Notifications automatically use **ox_lib**, **QBCore** or **ESX** if you have them.

---

## ✨ Features

| | Feature | What it does |
|---|---|---|
| 🛡️ | **Run-over protection** | Vehicles can't kill players on foot |
| 💥 | **Ramming protection** | Optional: block damage from vehicle rams too |
| 🔎 | **Driver detection** | Finds who did the VDM, at what speed, with which car |
| 📋 | **Discord logs** | Driver, victim, speed, vehicle, plate, strikes and license |
| ⚠️ | **Strike system** | Warn → alert admins → kick (you choose the numbers) |
| 🗺️ | **Zones** | No protection at race tracks, forced protection at hospitals... |
| 🛠️ | **Admin command** | Turn it on/off live, check or reset strikes |
| 🔌 | **Exports** | Let race / event scripts turn it off for a while |
| 🧍 | **NPC option** | Choose if running over NPCs counts as VDM |
| 🐢 | **Minimum speed** | Small bumps at low speed are ignored |
| 🌍 | **Languages** | English and Persian included, easy to add more |
| 🔔 | **Update checker** | Tells you in the console when a new version is out |

---

## 📦 Installation

1. Download the [latest version](https://github.com/ss-armin/ss-AntiVDM/archive/refs/heads/main.zip) and extract it.
2. Rename the folder to `ss-AntiVDM` and put it in your `resources` folder.
3. Add these lines to your `server.cfg`:

```cfg
ensure ss-AntiVDM

# Admins can use /antivdm and get VDM alerts
add_ace group.admin antivdm.admin allow
```

4. Restart your server. Done ✅

> Want Discord logs? Paste your webhook URL in `server/config.lua` → `ServerConfig.Webhook`.

---

## 🛠️ Admin Command

| Command | What it does |
|---|---|
| `/antivdm on` | Turn protection ON for everyone |
| `/antivdm off` | Turn protection OFF (events, chaos nights...) |
| `/antivdm status` | Show if it's ON or OFF |
| `/antivdm strikes [id]` | See how many strikes a player has |
| `/antivdm reset [id]` | Clear a player's strikes |

Works from the server console too.

---

## ⚙️ Configuration

**`config.lua`** — general settings

```lua
Config.Locale = 'en'            -- 'en' or 'fa'
Config.Enabled = true           -- ON when the server starts
Config.Notify = 'auto'          -- 'auto', 'ox_lib', 'qb', 'esx', 'native'

Config.Protection.RunOver = true
Config.Protection.Rammed = false

Config.Detection.MinSpeed = 20  -- km/h, slower hits are ignored
Config.Detection.CountNPCs = false
```

**`server/config.lua`** — server-only (never sent to players)

```lua
ServerConfig.Webhook = ''       -- Discord webhook URL
ServerConfig.AlertAdminsAt = 3  -- strikes before admins get a message
ServerConfig.KickAt = 5         -- strikes before kick (0 = never)
ServerConfig.ResetAfter = 30    -- minutes without VDM to clear strikes
```

### 🗺️ Zones

```lua
Config.Zones = {
    { name = 'Race Track', coords = vector3(1100.0, 2200.0, 50.0), radius = 150.0, mode = 'off' },
    { name = 'Pillbox Hospital', coords = vector3(298.0, -584.0, 43.0), radius = 60.0, mode = 'on' },
}
```

- `mode = 'off'` → no protection inside (VDM allowed)
- `mode = 'on'` → always protected inside, even after `/antivdm off`

### 🧑‍✈️ Skip strikes for some players

```cfg
add_ace group.admin antivdm.bypass allow
```

They are still logged to Discord, but never get strikes.

---

## 🔌 Exports

```lua
-- Server side
exports['ss-AntiVDM']:SetEnabled(false)       -- turn off for everyone
exports['ss-AntiVDM']:IsEnabled()
exports['ss-AntiVDM']:GetStrikes(playerId)
exports['ss-AntiVDM']:ResetStrikes(playerId)

-- Client side (only for this player, e.g. during a race)
exports['ss-AntiVDM']:SetLocalEnabled(false)
exports['ss-AntiVDM']:IsProtected()
```

---

## 🗂️ Files

```
ss-AntiVDM/
├── fxmanifest.lua
├── config.lua
├── client/
│   ├── main.lua
│   └── notify.lua
├── server/
│   ├── config.lua
│   ├── main.lua
│   └── version.lua
├── shared/
│   └── locale.lua
└── locales/
    ├── en.lua
    └── fa.lua
```

---

## ❓ FAQ

**Do NPCs also get protection?**
Yes. GTA applies the protection to every ped, so NPCs are protected too. `CountNPCs` only decides if hitting NPCs gives strikes.

**Do I need OneSync?**
No, but with OneSync (on by default) the server also double-checks every report to stop fake ones.

**It doesn't work on my server?**
Check if another script changes vehicle or weapon damage — it can override this one.

---

## 🤝 Support

Found a bug or have an idea? [Open an issue](https://github.com/ss-armin/ss-AntiVDM/issues).

If this script helps your server, please give it a ⭐ — it really helps!

<div align="center">

Made by [Armin](https://github.com/ss-armin) · [arminbtr.ir](https://arminbtr.ir)

</div>
