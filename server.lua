local maxDistance = 10.0

RegisterNetEvent('mmo-teleports:checkPerm', function(index, side)
    local src = source
    if math.type(index) ~= 'integer' or (side ~= 1 and side ~= 2) then return end

    local location = Config.teleportLocations[index]
    if not location then return end

    local perm = location[6]
    if Config.useAce and not (perm and IsPlayerAceAllowed(src, perm)) then return end

    local from = location[side]
    if #(GetEntityCoords(GetPlayerPed(src)) - vector3(from[1], from[2], from[3])) > maxDistance then return end

    TriggerClientEvent("mmo-teleports:tp", src, index, 3 - side)
end)