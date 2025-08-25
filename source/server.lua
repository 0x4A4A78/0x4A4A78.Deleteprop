ESX = exports["es_extended"]:getSharedObject()


local function ClearPlayerProps(playerId)
    local playerPed = GetPlayerPed(playerId)
    if not DoesEntityExist(playerPed) then return end


    ClearPedDecorations(playerPed)
    ResetPedVariation(playerPed)


    for _, obj in pairs(GetGamePool('CObject')) do
        if IsEntityAttachedToEntity(obj, playerPed) then
            DetachEntity(obj, true, true)
            DeleteEntity(obj)
        end
    end


    local playerPos = GetEntityCoords(playerPed)
    local radius = Config.DeleteRadius
    for _, obj in pairs(GetGamePool('CObject')) do
        local objPos = GetEntityCoords(obj)
        if Vdist(playerPos.x, playerPos.y, playerPos.z, objPos.x, objPos.y, objPos.z) < radius then
            SetEntityAsMissionEntity(obj, true, true)
            DeleteEntity(obj)
        end
    end
end

AddEventHandler('playerDropped', function(reason)
    local playerId = source
    ClearPlayerProps(playerId)
end)


if Config.EnableCommand then
    RegisterCommand(Config.ComName, function(source, args, rawCommand)
        local playerId = source
        local xPlayer = ESX.GetPlayerFromId(playerId)

        if xPlayer and Config.AllowedGroups[xPlayer.getGroup()] then
            ClearPlayerProps(playerId)
        else
            print("NO")
        end
    end, false)
end
