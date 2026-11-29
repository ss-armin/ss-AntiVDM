local system

local function detectSystem()
    if Config.Notify ~= 'auto' then
        return Config.Notify
    end

    if GetResourceState('ox_lib') == 'started' then return 'ox_lib' end
    if GetResourceState('qb-core') == 'started' then return 'qb' end
    if GetResourceState('es_extended') == 'started' then return 'esx' end

    return 'native'
end

-- kind: 'inform', 'success', 'warning' or 'error'
function Notify(message, kind)
    system = system or detectSystem()
    kind = kind or 'inform'

    if system == 'ox_lib' then
        TriggerEvent('ox_lib:notify', { title = 'AntiVDM', description = message, type = kind })
    elseif system == 'qb' then
        local types = { inform = 'primary', success = 'success', warning = 'error', error = 'error' }
        TriggerEvent('QBCore:Notify', message, types[kind] or 'primary')
    elseif system == 'esx' then
        TriggerEvent('esx:showNotification', message)
    else
        BeginTextCommandThefeedPost('STRING')
        AddTextComponentSubstringPlayerName(message)
        EndTextCommandThefeedPostTicker(false, false)
    end
end

RegisterNetEvent('ss-antivdm:notify', function(message, kind)
    Notify(message, kind)
end)
