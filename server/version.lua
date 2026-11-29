if not Config.VersionCheck then return end

local function isNewer(latest, current)
    local a, b = {}, {}
    for n in latest:gmatch('%d+') do a[#a + 1] = tonumber(n) end
    for n in current:gmatch('%d+') do b[#b + 1] = tonumber(n) end

    for i = 1, math.max(#a, #b) do
        local x, y = a[i] or 0, b[i] or 0
        if x ~= y then return x > y end
    end

    return false
end

CreateThread(function()
    Wait(3000)

    local resource = GetCurrentResourceName()
    local current = GetResourceMetadata(resource, 'version', 0) or '0.0.0'
    local url = 'https://raw.githubusercontent.com/ss-armin/ss-AntiVDM/main/fxmanifest.lua'

    PerformHttpRequest(url, function(status, body)
        if status ~= 200 or not body then return end

        local latest = body:match("version%s+'([%d%.]+)'")
        if not latest then return end

        if isNewer(latest, current) then
            print('^3[ss-AntiVDM]^7 ' .. L('new_version', latest, current))
            print('^3[ss-AntiVDM]^7 https://github.com/ss-armin/ss-AntiVDM')
        else
            print('^2[ss-AntiVDM]^7 ' .. L('up_to_date', current))
        end
    end, 'GET')
end)
