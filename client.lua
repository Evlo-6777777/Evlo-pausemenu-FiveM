local menuOpen = false
local allowNativePause = false

local function setBlur(state)
    if not PauseCfg.BlurScreen then return end
    if state then
        TriggerScreenblurFadeIn(150)
    else
        TriggerScreenblurFadeOut(150)
    end
end

local function closeMenu()
    if not menuOpen then return end
    menuOpen = false
    SetNuiFocus(false, false)
    setBlur(false)
    SendNUIMessage({ action = 'close' })
end

local function openMenu()
    if menuOpen or IsPauseMenuActive() then return end
    menuOpen = true
    SetNuiFocus(true, true)
    setBlur(true)

    local players = #GetActivePlayers()
    TriggerServerEvent('aypo-pausemenu:requestStats')

    SendNUIMessage({
        action = 'open',
        data = {
            name = PauseCfg.ServerName,
            subtitle = PauseCfg.Subtitle,
            discord = PauseCfg.DiscordUrl,
            rules = PauseCfg.RulesUrl,
            id = GetPlayerServerId(PlayerId()),
            players = players
        }
    })
end

RegisterNetEvent('aypo-pausemenu:stats', function(online, maxSlots)
    if not menuOpen then return end
    SendNUIMessage({
        action = 'stats',
        online = online,
        max = maxSlots
    })
end)

-- block default ESC pause screen and open custom UI instead
CreateThread(function()
    while true do
        Wait(0)

        if allowNativePause then
            if not IsPauseMenuActive() then
                allowNativePause = false
            end
        else
            SetPauseMenuActive(false)
            if IsControlJustReleased(0, 200) or IsControlJustReleased(0, 322) then
                if menuOpen then
                    closeMenu()
                else
                    openMenu()
                end
            end
        end
    end
end)

RegisterNUICallback('resume', function(_, cb)
    closeMenu()
    cb('ok')
end)

RegisterNUICallback('map', function(_, cb)
    closeMenu()
    allowNativePause = true
    ActivateFrontendMenu(GetHashKey('FE_MENU_VERSION_MP_PAUSE'), false, -1)
    cb('ok')
end)

RegisterNUICallback('settings', function(_, cb)
    closeMenu()
    allowNativePause = true
    ActivateFrontendMenu(GetHashKey('FE_MENU_VERSION_LANDING_MENU'), false, -1)
    cb('ok')
end)

RegisterNUICallback('disconnect', function(_, cb)
    closeMenu()
    TriggerServerEvent('aypo-pausemenu:drop')
    cb('ok')
end)

AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    if menuOpen then
        SetNuiFocus(false, false)
        setBlur(false)
    end
end)
