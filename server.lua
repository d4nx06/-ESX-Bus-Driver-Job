ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local ox = exports.ox_lib

RegisterNetEvent('nyvzx_bus:startRoute', function(routeIndex)
    print("Route Event erhalten:", routeIndex)
    TriggerClientEvent('nyvzx_bus:startRouteClient', source, routeIndex)
end)

RegisterNetEvent('nyvzx_bus:rewardStop', function()
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)

    if not xPlayer then
        print(("No xPlayer for %s"):format(src))
        return
    end

    print(("Player %s gets 20$ cash"):format(src))

    xPlayer.addMoney(20)
end)
