ESX = nil

Citizen.CreateThread(function()
	while ESX == nil do
		TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
		Citizen.Wait(0)
    end
end)

local locale = {}

local function loadLocale()
    local file = LoadResourceFile(GetCurrentResourceName(), 'locals/' .. Config.Locale .. '.json')
    if file then
        locale = json.decode(file)
    else
        print('Locale file not found: ' .. Config.Locale)
    end
end

loadLocale()

local currentRoute = nil
local currentStop = 1
local bus = nil
local deleteMarkerActive = false
local isFreezing = false

local function spawnBus()
    local model = Config.BusSpawn.model
    lib.requestModel(model)

    bus = CreateVehicle(model, Config.BusSpawn.coords.x, Config.BusSpawn.coords.y, Config.BusSpawn.coords.z, Config.BusSpawn.coords.w, true, false)
    SetVehicleOnGroundProperly(bus)
    SetPedIntoVehicle(PlayerPedId(), bus, -1)
end

local function freezeBus()
    isFreezing = true
    FreezeEntityPosition(bus, true)

    SetVehicleDoorOpen(bus, 0, false, false)
    SetVehicleDoorOpen(bus, 1, false, false)

    lib.notify({
        title = 'Haltestelle',
        description = 'Fahrgäste steigen ein und aus...',
        type = 'info'
    })

    Wait(5000)

    SetVehicleDoorShut(bus, 0, false)
    SetVehicleDoorShut(bus, 1, false)

    FreezeEntityPosition(bus, false)
    isFreezing = false
end

local function drawDeleteMarker()
    CreateThread(function()
        while deleteMarkerActive do
            DrawMarker(1, Config.DeleteMarker.coords.x, Config.DeleteMarker.coords.y, Config.DeleteMarker.coords.z - 1.0,
                0, 0, 0, 0, 0, 0, Config.DeleteMarker.size.x, Config.DeleteMarker.size.y, Config.DeleteMarker.size.z,
                255, 0, 0, 150, false, true, 2, nil, nil, false)

            if #(GetEntityCoords(PlayerPedId()) - Config.DeleteMarker.coords) < 3.0 then
                DeleteVehicle(bus)
                bus = nil
                deleteMarkerActive = false

                lib.notify({
                    title = 'Bus Depot',
                    description = 'Bus erfolgreich eingeparkt.',
                    type = 'success'
                })
            end

            Wait(0)
        end
    end)
end

local function drawStopMarkers()
    CreateThread(function()
        while currentRoute do
            local stop = currentRoute.stops[currentStop]

            DrawMarker(
                2, 
                stop.x, stop.y, stop.z + 1.0,
                0, 0, 0, 0, 0, 0,
                0.5, 0.5, 0.5,
                255, 255, 0, 200,
                false, true, 2, nil, nil, false
            )

            Wait(0)
        end
    end)
end

local blips = {
     {title = Config.NPC.BlipName, colour = Config.NPC.BlipColor, id = Config.NPC.BlipID, x = Config.NPC.coords.x, y = Config.NPC.coords.y, z = Config.NPC.coords.z}
  }

RegisterNetEvent('nyvzx_bus:startRouteClient', function(routeIndex)
    currentRoute = Config.Routes[routeIndex]
    currentStop = 1

    spawnBus()

    lib.notify({
        title = 'Bus Route',
        description = 'Route gestartet: ' .. currentRoute.name,
        type = 'success'
    })

    SetNewWaypoint(currentRoute.stops[currentStop].x, currentRoute.stops[currentStop].y)

    drawStopMarkers()

    CreateThread(function()
        while currentRoute do
            local stop = currentRoute.stops[currentStop]
            local coords = GetEntityCoords(PlayerPedId())

            if #(coords - stop) < 10.0 and not isFreezing then
                freezeBus()
                Citizen.Wait(1000) -- A short break to make sure the doors are closed.
                TriggerServerEvent('nyvzx_bus:rewardStop')

                currentStop += 1

                if currentStop <= #currentRoute.stops then
                    lib.notify({
                        title = locale.good_job,
                        description = locale.next_location,
                        type = 'success'
                    })

                    SetNewWaypoint(currentRoute.stops[currentStop].x, currentRoute.stops[currentStop].y)
                else
                    lib.notify({
                        title = locale.good_job,
                        description = locale.back_to_depot,
                        type = 'success'
                    })

                    SetNewWaypoint(Config.DepotReturn.x, Config.DepotReturn.y)

                    deleteMarkerActive = true
                    drawDeleteMarker()

                    currentRoute = nil
                end
            end

            Wait(500)
        end
    end)
end)

local depotNPC = nil

local function spawnDepotNPC()
    local model = Config.NPC.model
    lib.requestModel(model)

    depotNPC = CreatePed(4, model, Config.NPC.coords.x, Config.NPC.coords.y, Config.NPC.coords.z -1, Config.NPC.coords.w, false, true)
    SetEntityInvincible(depotNPC, true)
    FreezeEntityPosition(depotNPC, true)
    SetBlockingOfNonTemporaryEvents(depotNPC, true)

    if Config.NPC.scenario then
        TaskStartScenarioInPlace(depotNPC, Config.NPC.scenario, 0, true)
    end
end

CreateThread(function()
    spawnDepotNPC()
end)

Citizen.CreateThread(function()

    for _, info in pairs(blips) do
      info.blip = AddBlipForCoord(info.x, info.y, info.z)
      SetBlipSprite(info.blip, info.id)
      SetBlipDisplay(info.blip, 4)
      SetBlipScale(info.blip, 0.8)
      SetBlipColour(info.blip, info.colour)
      SetBlipAsShortRange(info.blip, true)
	  BeginTextCommandSetBlipName("STRING")
      AddTextComponentString(info.title)
      EndTextCommandSetBlipName(info.blip)
    end
end)

-- ox_target
exports.ox_target:addBoxZone({
    coords = Config.StartPoint,
    size = vec3(2, 2, 2),
    rotation = 0,
    debug = false,
    options = {
        {
            name = 'bus_start',
            label = locale.start_bus_route,
            icon = 'fa-solid fa-route',
            onSelect = function()
                local options = {}

                for i, v in ipairs(Config.Routes) do
                    options[#options+1] = {
                        title = v.name,
                        description = 'Haltestellen: ' .. #v.stops,
                        onSelect = function()
                            TriggerServerEvent('nyvzx_bus:startRoute', i)
                        end
                    }
                end

                lib.registerContext({
                    id = 'bus_routes_menu',
                    title = locale.bus_routes,
                    options = options
                })

                lib.showContext('bus_routes_menu')
            end
        }
    }
})