--[[
    Pigeon No Health Regen: client.

    GTA slowly heals a hurt player by itself, up to half their health. Two per-player settings control it:
    - SetPlayerHealthRechargeMultiplier: how fast it heals. 0.0 stops it, 1.0 is GTA's speed.
    - SetPlayerHealthRechargeLimit: how far it heals, as a share of full health. GTA's is 0.5.

    GTA resets the speed whenever the player's character changes, so both are applied again every
    Config.ReapplySeconds and straight away on respawn.
]]

local RESOURCE = GetCurrentResourceName()

local function clamp(value, low, high, default)
    value = tonumber(value)
    if not value then return default end
    return math.max(low, math.min(high, value + 0.0))
end

local function apply(speed, limit)
    local player = PlayerId()
    SetPlayerHealthRechargeMultiplier(player, speed)
    SetPlayerHealthRechargeLimit(player, limit)
end

local function applyConfig()
    apply(clamp(Config.RegenSpeed, 0.0, 10.0, 0.0), clamp(Config.RegenUpTo, 0.0, 1.0, 0.5))
end

CreateThread(function()
    while true do
        applyConfig()
        Wait(math.floor((Config.ReapplySeconds or 1.0) * 1000))
    end
end)

AddEventHandler('playerSpawned', applyConfig)

-- GTA's own healing again when the resource stops.
AddEventHandler('onResourceStop', function(resource)
    if resource == RESOURCE then apply(1.0, 0.5) end
end)
