local strikes = {}
local lastReport = {}
local oneSync = GetConvar('onesync', 'off') ~= 'off'

GlobalState['ss-antivdm:enabled'] = Config.Enabled

---------------------------------------------------------------------
-- Helpers
---------------------------------------------------------------------
local function notify(src, message, kind)
    TriggerClientEvent('ss-antivdm:notify', src, message, kind)
end

local function isAdmin(src)
    return src == 0 or IsPlayerAceAllowed(src, ServerConfig.AdminAce)
end

local function getIdentifier(src, prefix)
    for _, id in ipairs(GetPlayerIdentifiers(src)) do
        if id:sub(1, #prefix) == prefix then
            return id
        end
    end
end

local function playerKey(src)
    return getIdentifier(src, 'license:') or ('id:' .. src)
end

local function playerLabel(src)
    return ('%s (ID %d)'):format(GetPlayerName(src) or 'unknown', src)
end

local function setEnabled(state)
    GlobalState['ss-antivdm:enabled'] = state == true
end

---------------------------------------------------------------------
-- Strikes
---------------------------------------------------------------------
local function addStrike(src)
    local key = playerKey(src)
    local now = os.time()
    local entry = strikes[key]

    if not entry or now - entry.last > ServerConfig.ResetAfter * 60 then
        entry = { count = 0 }
    end

    entry.count = entry.count + 1
    entry.last = now
    strikes[key] = entry

    return entry.count
end

local function getStrikes(src)
    local entry = strikes[playerKey(src)]
    return entry and entry.count or 0
end

local function resetStrikes(src)
    strikes[playerKey(src)] = nil
end

---------------------------------------------------------------------
-- Discord log
---------------------------------------------------------------------
local function sendLog(src, data, count)
    if ServerConfig.Webhook == '' then return end

    local discord = getIdentifier(src, 'discord:')
    local driver = playerLabel(src)

    if discord then
        driver = driver .. '\n<@' .. discord:sub(9) .. '>'
    end

    local embed = {
        title = '🚗 VDM Detected',
        color = 15158332,
        fields = {
            { name = 'Driver', value = driver, inline = true },
            { name = 'Victim', value = data.npc and 'NPC' or playerLabel(data.target), inline = true },
            { name = 'Speed', value = data.speed .. ' km/h', inline = true },
            { name = 'Vehicle', value = ('%s [%s]'):format(data.model, data.plate), inline = true },
            { name = 'Strikes', value = count and tostring(count) or 'Bypass', inline = true },
            { name = 'License', value = getIdentifier(src, 'license:') or 'n/a', inline = false },
        },
        footer = { text = 'ss-AntiVDM' },
        timestamp = os.date('!%Y-%m-%dT%H:%M:%SZ'),
    }

    PerformHttpRequest(ServerConfig.Webhook, function() end, 'POST',
        json.encode({ username = ServerConfig.WebhookName, embeds = { embed } }),
        { ['Content-Type'] = 'application/json' })
end

local function alertAdmins(message)
    for _, id in ipairs(GetPlayers()) do
        id = tonumber(id)
        if IsPlayerAceAllowed(id, ServerConfig.AdminAce) then
            notify(id, message, 'warning')
        end
    end

    print('^3[ss-AntiVDM]^7 ' .. message)
end

---------------------------------------------------------------------
-- VDM reports from the driver's client
---------------------------------------------------------------------
RegisterNetEvent('ss-antivdm:hit', function(data)
    local src = source
    if type(data) ~= 'table' or type(data.speed) ~= 'number' then return end

    -- Rate limit: max one report per second per player
    local now = os.time()
    if lastReport[src] and now - lastReport[src] < 1 then return end
    lastReport[src] = now

    if not data.npc then
        data.target = tonumber(data.target)
        if not data.target or not GetPlayerName(data.target) then return end
    end

    -- Basic anti-abuse checks (need OneSync)
    if oneSync then
        local ped = GetPlayerPed(src)
        if GetVehiclePedIsIn(ped, false) == 0 then return end

        if not data.npc then
            local distance = #(GetEntityCoords(ped) - GetEntityCoords(GetPlayerPed(data.target)))
            if distance > 20.0 then return end
        end
    end

    data.speed = math.floor(data.speed)
    data.plate = tostring(data.plate or '?'):sub(1, 8)
    data.model = tostring(data.model or '?'):sub(1, 32)

    if IsPlayerAceAllowed(src, ServerConfig.BypassAce) then
        sendLog(src, data, nil)
        return
    end

    local count = addStrike(src)
    sendLog(src, data, count)
    notify(src, L('vdm_warning', count), 'error')

    if not data.npc and Config.Detection.NotifyVictim then
        notify(data.target, L('vdm_victim'), 'inform')
    end

    if ServerConfig.KickAt > 0 and count >= ServerConfig.KickAt then
        alertAdmins(L('admin_alert', GetPlayerName(src) or '?', src, count))
        DropPlayer(src, L('kick_reason'))
    elseif ServerConfig.AlertAdminsAt > 0 and count >= ServerConfig.AlertAdminsAt then
        alertAdmins(L('admin_alert', GetPlayerName(src) or '?', src, count))
    end
end)

AddEventHandler('playerDropped', function()
    lastReport[source] = nil
end)

---------------------------------------------------------------------
-- Admin command
---------------------------------------------------------------------
RegisterCommand(Config.Command, function(src, args)
    local function reply(message, kind)
        if src == 0 then
            print('[ss-AntiVDM] ' .. message)
        else
            notify(src, message, kind or 'inform')
        end
    end

    if not isAdmin(src) then
        return reply(L('no_permission'), 'error')
    end

    local action = (args[1] or 'status'):lower()

    if action == 'on' or action == 'off' then
        setEnabled(action == 'on')
        reply(L(action == 'on' and 'enabled' or 'disabled'), 'success')
    elseif action == 'status' then
        local state = GlobalState['ss-antivdm:enabled'] and 'state_on' or 'state_off'
        reply(L('status', L(state)))
    elseif action == 'strikes' or action == 'reset' then
        local target = tonumber(args[2])

        if not target or not GetPlayerName(target) then
            return reply(L('player_not_found'), 'error')
        end

        if action == 'strikes' then
            reply(L('strikes_info', playerLabel(target), getStrikes(target)))
        else
            resetStrikes(target)
            reply(L('strikes_reset', playerLabel(target)), 'success')
        end
    else
        reply(L('usage', Config.Command))
    end
end, false)

---------------------------------------------------------------------
-- Exports for other scripts
-- exports['ss-AntiVDM']:SetEnabled(false)
---------------------------------------------------------------------
exports('SetEnabled', setEnabled)
exports('IsEnabled', function() return GlobalState['ss-antivdm:enabled'] == true end)
exports('GetStrikes', getStrikes)
exports('ResetStrikes', resetStrikes)
