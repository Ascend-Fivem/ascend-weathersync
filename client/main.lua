-- For the scripts that put one player inside a house or a menu: the same light for them, whatever the time outside.
-- The weather stays the one of the server: ZexM cannot change it for one player.
local INSIDE_HOUR = 18

---@type { hour: integer, minute: integer }?
local timeBefore

local function enableSync()
    if not timeBefore then return end

    PauseClock(false)
    NetworkOverrideClockTime(timeBefore.hour, timeBefore.minute, 0) -- then ZexM gives the time of the server again
    timeBefore = nil
end

local function disableSync()
    if timeBefore then return end

    timeBefore = {
        hour = GetClockHours(),
        minute = GetClockMinutes()
    }

    PauseClock(true)
    NetworkOverrideClockTime(INSIDE_HOUR, 0, 0)
end

RegisterNetEvent('ascend-weathersync:client:EnableSync', enableSync)
RegisterNetEvent('ascend-weathersync:client:DisableSync', disableSync)

AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() then enableSync() end
end)
