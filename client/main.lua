local RUN_OVER = GetHashKey('WEAPON_RUN_OVER_BY_CAR')
local RAMMED = GetHashKey('WEAPON_RAMMED_BY_CAR')

local localEnabled = true
local currentZone = nil
local lastProtected = nil
local cooldowns = {}

local ignoredClasses = {}
for _, class in ipairs(Config.Detection.IgnoredVehicleClasses) do
    ignoredClasses[class] = true
end

---------------------------------------------------------------------
-- Zones
---------------------------------------------------------------------
local function getZone(coords)
    for _, zone in ipairs(Config.Zones) do
        if #(coords - zone.coords) <= zone.radius then
            return zone
        end
    end
end

local function isProtected()
    if currentZone then
        return currentZone.mode == 'on'
    end

    return GlobalState['ss-antivdm:enabled'] ~= false and localEnabled
end

---------------------------------------------------------------------
-- Protection
---------------------------------------------------------------------
local function applyProtection(state)
    local value = state and 0.0 or 1.0

    if Config.Protection.RunOver then
        SetWeaponDamageModifier(RUN_OVER, value)
    end

    if Config.Protection.Rammed then
        SetWeaponDamageModifier(RAMMED, value)
    end
end

CreateThread(function()
    while true do
        local zone = getZone(GetEntityCoords(PlayerPedId()))

        if zone ~= currentZone then
            if Config.ZoneNotify then
                if zone then
                    local off = zone.mode == 'off'
                    Notify(L(off and 'zone_off' or 'zone_on', zone.name), off and 'warning' or 'success')
                else
                    Notify(L('zone_left', currentZone.name), 'inform')
                end
            end

            currentZone = zone
        end

        local protected = isProtected()

        if protected then
            applyProtection(true)
        elseif lastProtected ~= false then
            applyProtection(false)
        end

        lastProtected = protected
        Wait(Config.Protection.Interval)
    end
end)

---------------------------------------------------------------------
-- Detection (runs on the driver's side)
---------------------------------------------------------------------
local function canReport(key)
    local now = GetGameTimer()

    if cooldowns[key] and now - cooldowns[key] < Config.Detection.Cooldown * 1000 then
        return false
    end

    cooldowns[key] = now
    return true
end

local function report(vehicle, speed, target, isNpc)
    TriggerServerEvent('ss-antivdm:hit', {
        target = target,
        npc = isNpc,
        speed = math.floor(speed),
        plate = GetVehicleNumberPlateText(vehicle),
        model = GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)),
    })
end

local function isHit(vehicle, vehicleCoords, ped)
    return ped ~= 0
        and not IsPedInAnyVehicle(ped, false)
        and #(vehicleCoords - GetEntityCoords(ped)) < 8.0
        and IsEntityTouchingEntity(vehicle, ped)
end

CreateThread(function()
    if not Config.Detection.Enabled then return end

    while true do
        local sleep = 500
        local ped = PlayerPedId()
        local vehicle = GetVehiclePedIsIn(ped, false)

        if vehicle ~= 0
            and GetPedInVehicleSeat(vehicle, -1) == ped
            and not ignoredClasses[GetVehicleClass(vehicle)]
            and isProtected() then

            sleep = 100
            local speed = GetEntitySpeed(vehicle) * 3.6

            if speed >= Config.Detection.MinSpeed then
                sleep = 50
                local vehicleCoords = GetEntityCoords(vehicle)

                for _, player in ipairs(GetActivePlayers()) do
                    if player ~= PlayerId() and isHit(vehicle, vehicleCoords, GetPlayerPed(player)) then
                        local serverId = GetPlayerServerId(player)

                        if canReport('player:' .. serverId) then
                            report(vehicle, speed, serverId, false)
                        end
                    end
                end

                if Config.Detection.CountNPCs then
                    for _, npc in ipairs(GetGamePool('CPed')) do
                        if not IsPedAPlayer(npc)
                            and not IsPedDeadOrDying(npc, true)
                            and isHit(vehicle, vehicleCoords, npc)
                            and canReport('npc:' .. npc) then
                            report(vehicle, speed, nil, true)
                        end
                    end
                end
            end
        end

        Wait(sleep)
    end
end)

---------------------------------------------------------------------
-- Exports for other scripts (races, events...)
-- exports['ss-AntiVDM']:SetLocalEnabled(false)
---------------------------------------------------------------------
exports('SetLocalEnabled', function(state)
    localEnabled = state ~= false
end)

exports('IsProtected', isProtected)
