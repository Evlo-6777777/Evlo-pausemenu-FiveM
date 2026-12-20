RegisterNetEvent('aypo-pausemenu:requestStats', function()
    local src = source
    if not src or src <= 0 then return end

    local online = #GetPlayers()
    local maxSlots = GetConvarInt('sv_maxclients', 32)
    TriggerClientEvent('aypo-pausemenu:stats', src, online, maxSlots)
end)

RegisterNetEvent('aypo-pausemenu:drop', function()
    local src = source
    if not src or src <= 0 then return end
    DropPlayer(src, PauseCfg.DisconnectText)
end)
