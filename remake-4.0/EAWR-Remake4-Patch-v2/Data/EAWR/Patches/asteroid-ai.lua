function FindAllObjectsForTypesAndPlayerWithAllies(playerObject, t)
    local result = {}
    for i, currentType in pairs(t) do
        local objects = Find_All_Objects_Of_Type(t[i])
        if objects then
            for i, object in pairs(objects) do
                local owner = object.Get_Owner()
                if owner == playerObject or owner.Is_Ally(playerObject) then
                    table.insert(result, object)
                end
            end
		end
	end
	return result
end

function GetObjectCountForPlayer(playerObject, objectTypes)
    local result = FindAllObjectsForTypesAndPlayer(playerObject, objectTypes)
    if result then
        return table.getn(result)
    end
    return 0
end

function GetObjectCountForPlayerAndAllies(playerObject, objectTypes)
    local result = FindAllObjectsForTypesAndPlayerWithAllies(playerObject, objectTypes)
	if result then
		return table.getn(result)
	end
	return 0
end
