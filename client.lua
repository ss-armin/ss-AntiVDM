-- ss-AntiVDM | https://github.com/ss-armin/ss-AntiVDM

local RUN_OVER = `WEAPON_RUN_OVER_BY_CAR`
local RAMMED = `WEAPON_RAMMED_BY_CAR`

CreateThread(function()
    while true do
        if Config.DisableRunOver then
            SetWeaponDamageModifier(RUN_OVER, 0.0)
        end

        if Config.DisableRammed then
            SetWeaponDamageModifier(RAMMED, 0.0)
        end

        Wait(Config.Interval)
    end
end)
