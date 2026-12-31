-- Two worlds.
local CIVILIZATION = "CIVILIZATION_SGA_BRS"
local PROPERTY = "TWO_WORLDS_COMBAT"
local MAX_STRENGTH = 5
local lastNotification = {}

ExposedMembers.BRS_Table = ExposedMembers.BRS_Table or {}

local function GetBRSPlayer(id)
    local config = id and PlayerConfigurations[id]
    if config and config:GetCivilizationTypeName() == CIVILIZATION then return Players[id] end
end

local function Refresh(id, shouldNotify, removedUnitID)
    local player = GetBRSPlayer(id)
    if not player then return end
    local diplomacy = player:GetDiplomacy()
    local homeUnits = 0
    local enemyUnits = {}
    for _, unit in player:GetUnits():Members() do
        local info = GameInfo.Units[unit:GetType()]
        if unit:GetID() ~= removedUnitID and info and (info.Combat > 0 or info.RangedCombat > 0 or info.Bombard > 0) then
            local plot = Map.GetPlot(unit:GetX(), unit:GetY())
            local owner = plot and plot:GetOwner() or -1
            if owner == id then
                homeUnits = homeUnits + 1
            elseif owner >= 0 and diplomacy:IsAtWarWith(owner) then
                enemyUnits[unit:GetID()] = true
            end
        end
    end

    local bonus = math.min(homeUnits, MAX_STRENGTH)
    for _, unit in player:GetUnits():Members() do
        if unit:GetID() ~= removedUnitID then
            local strength = enemyUnits[unit:GetID()] and bonus or 0
            if unit:GetProperty(PROPERTY) ~= strength then unit:SetProperty(PROPERTY, strength) end
        end
    end

    local send = ExposedMembers.BRS_Table.SendTwoWorldsNotification
    local turn = Game.GetCurrentGameTurn()
    if shouldNotify and send and player:IsHuman() and bonus > 0 and next(enemyUnits) and lastNotification[id] ~= turn then
        lastNotification[id] = turn
        send(id, bonus)
    end
end

local function OnUnitChanged(id) Refresh(id, false) end
local function OnDiplomacyChanged(first, second)
    OnUnitChanged(first)
    OnUnitChanged(second)
end

Events.PlayerTurnActivated.Add(function(id) Refresh(id, true) end)
Events.UnitMoveComplete.Add(OnUnitChanged)
Events.UnitAddedToMap.Add(OnUnitChanged)
Events.UnitRemovedFromMap.Add(function(id, unitID) Refresh(id, false, unitID) end)
Events.DiplomacyDeclareWar.Add(OnDiplomacyChanged)
Events.DiplomacyMakePeace.Add(OnDiplomacyChanged)
if Events.UnitTeleported then Events.UnitTeleported.Add(OnUnitChanged) end
if GameEvents and GameEvents.CityConquered then GameEvents.CityConquered.Add(OnDiplomacyChanged) end
for _, player in ipairs(PlayerManager.GetAliveMajors()) do OnUnitChanged(player:GetID()) end
