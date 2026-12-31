-- Burning eye.
local LEADER = "LEADER_SGA_BRS"
local DURATION = "BRS_BURNING_DURATION"
local EXTENSIONS = "BRS_BURNING_EXTENSIONS"
local LAST_TURN = "BRS_BURNING_LAST_TURN"
local COMBAT = 5
local MOVEMENT = 1
local MAX_EXTENSIONS = 2
local lastNotification = {}

ExposedMembers.BRS_Table = ExposedMembers.BRS_Table or {}

local function GetBRSPlayer(id)
    local config = id and PlayerConfigurations[id]
    if config and config:GetLeaderTypeName() == LEADER then return Players[id] end
end

local function IsMajor(id)
    local player = id and Players[id]
    return player and player:IsMajor()
end

local function AtMajorWar(player)
    local diplomacy = player:GetDiplomacy()
    for _, rival in ipairs(PlayerManager.GetAliveMajors()) do
        if rival:GetID() ~= player:GetID() and diplomacy:IsAtWarWith(rival:GetID()) then return true end
    end
    return false
end

local function ApplyToUnit(unit, active)
    local info = GameInfo.Units[unit:GetType()]
    local combatUnit = info and (info.Combat > 0 or info.RangedCombat > 0 or info.Bombard > 0)
    local combat = active and combatUnit and COMBAT or 0
    local movement = active and combatUnit and MOVEMENT or 0
    if unit:GetProperty("BURNING_EYE_COMBAT") ~= combat then unit:SetProperty("BURNING_EYE_COMBAT", combat) end
    if unit:GetProperty("BURNING_EYE_MOVEMENT") ~= movement then unit:SetProperty("BURNING_EYE_MOVEMENT", movement) end
end

local function Sync(player)
    local active = (player:GetProperty(DURATION) or 0) > 0
    for _, unit in player:GetUnits():Members() do ApplyToUnit(unit, active) end
end

local function Notify(player)
    local id = player:GetID()
    local turn = Game.GetCurrentGameTurn()
    local send = ExposedMembers.BRS_Table.SendBurningEyeNotification
    local duration = player:GetProperty(DURATION) or 0
    if send and player:IsHuman() and duration > 0 and lastNotification[id] ~= turn then
        lastNotification[id] = turn
        send(id, COMBAT, MOVEMENT, duration)
    end
end

local function Start(id, rivalID)
    local player = GetBRSPlayer(id)
    if not player or not IsMajor(rivalID) or (player:GetProperty(DURATION) or 0) > 0 then return end
    player:SetProperty(DURATION, 1)
    player:SetProperty(EXTENSIONS, 0)
    player:SetProperty(LAST_TURN, Game.GetCurrentGameTurn())
    Sync(player)
    Notify(player)
end

local function CheckPeace(id)
    local player = GetBRSPlayer(id)
    if player and (player:GetProperty(DURATION) or 0) > 0 and not AtMajorWar(player) then
        player:SetProperty(DURATION, 0)
        Sync(player)
    end
end

Events.DiplomacyDeclareWar.Add(function(first, second)
    Start(first, second)
    Start(second, first)
end)

Events.DiplomacyMakePeace.Add(function(first, second)
    CheckPeace(first)
    CheckPeace(second)
end)

Events.PlayerTurnActivated.Add(function(id)
    local player = GetBRSPlayer(id)
    if not player then return end
    local duration = player:GetProperty(DURATION) or 0
    if duration <= 0 then return end
    local turn = Game.GetCurrentGameTurn()
    if not AtMajorWar(player) then
        player:SetProperty(DURATION, 0)
        Sync(player)
    elseif player:GetProperty(LAST_TURN) ~= turn then
        player:SetProperty(LAST_TURN, turn)
        player:SetProperty(DURATION, duration - 1)
        Sync(player)
        Notify(player)
    end
end)

Events.UnitKilledInCombat.Add(function(killed, _, attacker)
    local player = GetBRSPlayer(attacker)
    if not player or attacker == killed or not IsMajor(killed) then return end
    local duration = player:GetProperty(DURATION) or 0
    local extensions = player:GetProperty(EXTENSIONS) or 0
    if duration > 0 and extensions < MAX_EXTENSIONS and player:GetDiplomacy():IsAtWarWith(killed) then
        player:SetProperty(DURATION, duration + 1)
        player:SetProperty(EXTENSIONS, extensions + 1)
    end
end)

Events.UnitAddedToMap.Add(function(id, unitID)
    local player = GetBRSPlayer(id)
    local unit = player and player:GetUnits():FindID(unitID)
    if unit then ApplyToUnit(unit, (player:GetProperty(DURATION) or 0) > 0) end
end)

for _, player in ipairs(PlayerManager.GetAliveMajors()) do
    if GetBRSPlayer(player:GetID()) then
        local duration = player:GetProperty(DURATION) or 0
        if duration > 0 and player:GetProperty(EXTENSIONS) == nil then
            player:SetProperty(DURATION, AtMajorWar(player) and math.min(duration, 3) or 0)
            player:SetProperty(EXTENSIONS, math.min(MAX_EXTENSIONS, duration - 1))
        end
        Sync(player)
    end
end
