-- Otherworldly nexus.
local CIVILIZATION = "CIVILIZATION_SGA_BRS"
local nexus = GameInfo.Districts.DISTRICT_SGA_BRS_OTHERWORLDLY_NEXUS
local WAR_SPAWN_TURN = "BRS_NEXUS_WAR_SPAWN_TURN"
local WORLD_UNITS = "BRS_NEXUS_BEST_"

local function GetBRSPlayer(id)
    local config = id and PlayerConfigurations[id]
    if config and config:GetCivilizationTypeName() == CIVILIZATION then return Players[id] end
end

local function Eligible(info)
    return info and info.Domain == "DOMAIN_LAND" and info.Combat > 0
        and (info.AllowBarbarians == true or info.AllowBarbarians == 1)
end

local function Remember(player, unit)
    local info = unit and GameInfo.Units[unit:GetType()]
    if not Eligible(info) or not info.PromotionClass then return end
    local key = WORLD_UNITS .. info.PromotionClass
    local previous = GameInfo.Units[player:GetProperty(key) or ""]
    if not Eligible(previous) or info.Combat > previous.Combat then player:SetProperty(key, info.UnitType) end
end

local classKeys = {}
for class in GameInfo.UnitPromotionClasses() do
    classKeys[#classKeys + 1] = WORLD_UNITS .. class.PromotionClassType
end

local function Spawn(player, x, y)
    local noBarbarians = GameConfiguration and GameConfiguration.GetValue("GAME_NO_BARBARIANS")
    if noBarbarians == true or noBarbarians == 1 then return false end
    local barbarians = PlayerManager.GetAliveBarbarians()
    local barbarian = barbarians and barbarians[1]
    if not barbarian then return false end
    local destination
    for direction = 0, 5 do
        local plot = Map.GetAdjacentPlot(x, y, direction)
        if plot and not plot:IsWater() and not plot:IsImpassable() and not plot:IsCity() and plot:GetUnitCount() == 0 then
            destination = plot
            break
        end
    end
    if not destination then return false end

    local choices = {}
    for _, key in ipairs(classKeys) do
        local name = player:GetProperty(key)
        if name and Eligible(GameInfo.Units[name]) then choices[#choices + 1] = name end
    end
    table.sort(choices)
    local name = #choices > 0 and choices[1 + Game.GetRandNum(#choices, "BRS Nexus unit")] or "UNIT_WARRIOR"
    return UnitManager.InitUnit(barbarian:GetID(), name, destination:GetX(), destination:GetY()) ~= nil
end

local function OnConstruction(id, _, _, x, y, kind, _, _, progress, _, pillaged)
    local player = GetBRSPlayer(id)
    if not player or kind ~= nexus.Index or not progress or progress < 100 or pillaged then return end
    local key = "BRS_NEXUS_" .. x .. "_" .. y
    if player:GetProperty(key) then return end
    player:SetProperty(key, 1)
    Spawn(player, x, y)
end

local function War(id, rivalID)
    local player = GetBRSPlayer(id)
    local rival = Players[rivalID]
    local turn = Game.GetCurrentGameTurn()
    if not player or not rival or not rival:IsMajor() or player:GetProperty(WAR_SPAWN_TURN) == turn then return end
    for _, district in player:GetDistricts():Members() do
        if district:GetType() == nexus.Index and district:IsComplete() and not district:IsPillaged()
            and Spawn(player, district:GetX(), district:GetY()) then
            player:SetProperty(WAR_SPAWN_TURN, turn)
            return
        end
    end
end

if nexus then
    Events.UnitAddedToMap.Add(function(id, unitID)
        local player = GetBRSPlayer(id)
        if player then Remember(player, player:GetUnits():FindID(unitID)) end
    end)
    Events.DiplomacyDeclareWar.Add(function(first, second)
        War(first, second)
        War(second, first)
    end)
    Events.DistrictBuildProgressChanged.Add(OnConstruction)
    for _, player in ipairs(PlayerManager.GetAliveMajors()) do
        if GetBRSPlayer(player:GetID()) then
            for _, unit in player:GetUnits():Members() do Remember(player, unit) end
            for _, district in player:GetDistricts():Members() do
                if district:GetType() == nexus.Index and district:IsComplete() then
                    player:SetProperty("BRS_NEXUS_" .. district:GetX() .. "_" .. district:GetY(), 1)
                end
            end
        end
    end
end
