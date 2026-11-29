<div align="center">

# 🚗 ss-AntiVDM

**Lightweight Anti Vehicle Deathmatch (VDM) script for FiveM**

Stop players from killing others by running them over — keep your RP server fair.

![FiveM](https://img.shields.io/badge/FiveM-Resource-F40552?style=for-the-badge&logo=fivem&logoColor=white)
![Lua](https://img.shields.io/badge/Lua-5.4-2C2D72?style=for-the-badge&logo=lua&logoColor=white)
![All Frameworks](https://img.shields.io/badge/Works_with-ALL_Frameworks-00B894?style=for-the-badge)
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
> Not sure which framework you have? It doesn't matter. It works either way.

---

## ✨ Features

- 🛡️ **No run-over damage** — vehicles can't be used as weapons against players on foot
- 💥 **Optional ramming protection** — also block damage from vehicle rams
- ⚡ **Optimized** — runs only once per second, minimal resource usage
- 🔌 **Standalone** — no framework needed, works on every server
- ⚙️ **Simple config** — turn each protection on or off in one file

## 📦 Installation

1. Download the [latest version](https://github.com/ss-armin/ss-AntiVDM/archive/refs/heads/main.zip) and extract it.
2. Rename the folder to `ss-AntiVDM` and put it in your `resources` folder.
3. Add this line to your `server.cfg`:

```cfg
ensure ss-AntiVDM
```

4. Restart your server. Done ✅

## ⚙️ Configuration

All options are in `config.lua`:

```lua
Config.DisableRunOver = true   -- No damage when run over by a vehicle
Config.DisableRammed  = false  -- No damage when rammed by a vehicle
Config.Interval       = 1000   -- How often (ms) the protection is re-applied
```

## 🗂️ Files

```
ss-AntiVDM/
├── fxmanifest.lua
├── config.lua
└── client.lua
```

## 🤝 Support

Found a bug or have an idea? [Open an issue](https://github.com/ss-armin/ss-AntiVDM/issues).

If this script helps your server, please give it a ⭐ — it really helps!

<div align="center">

Made by [Armin](https://github.com/ss-armin) · [arminbtr.ir](https://arminbtr.ir)

</div>
