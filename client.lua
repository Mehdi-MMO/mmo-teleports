local drawDistance = 30.0
local useDistance = 1.4
local shownText
local points = {}

for index, location in ipairs(Config.teleportLocations) do
    for side = 1, 2 do
        local coords = location[side]
        points[#points + 1] = {
            index = index,
            side = side,
            coords = vector3(coords[1], coords[2], coords[3] - 1),
            color = location[3],
            text = location[side + 3]
        }
    end
end

local function toggleText(text)
    if text == shownText then return end
    shownText = text
    if text then
        lib.showTextUI(text)
    else
        lib.hideTextUI()
    end
end

Citizen.CreateThread(function()
    local teleportKey = Config.teleportKey

    while true do
        local wait = 500
        local text
        local playerLoc = GetEntityCoords(PlayerPedId())

        for _, point in ipairs(points) do
            local distance = #(playerLoc - point.coords)

            if distance < drawDistance then
                wait = 0
                DrawMarker(1, point.coords.x, point.coords.y, point.coords.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.2, 1.2, 0.2, point.color[1], point.color[2], point.color[3], 100, false, false, 2, false, nil, nil, false)

                if distance < useDistance then
                    local controlName = string.sub(GetControlInstructionalButton(1, teleportKey, false), 3)
                    text = "[" .. controlName .. "] - " .. point.text

                    if IsControlJustReleased(1, teleportKey) then
                        TriggerServerEvent("mmo-teleports:checkPerm", point.index, point.side)
                    end
                end
            end
        end

        toggleText(text)
        Citizen.Wait(wait)
    end
end)

RegisterNetEvent('mmo-teleports:tp', function(index, side)
    local location = Config.teleportLocations[index]
    local coords = location[side]
    local entity = PlayerPedId()
    local withVehicle = location.vehicles

    if withVehicle == nil then
        withVehicle = Config.teleportVehicles
    end

    if withVehicle and IsPedInAnyVehicle(entity, true) then
        entity = GetVehiclePedIsUsing(entity)
    end

    SetEntityCoords(entity, coords[1], coords[2], coords[3] - 1, false, false, false, false)
    SetEntityHeading(entity, coords[4])
end)