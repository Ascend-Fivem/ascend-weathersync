-- The commands, and what the other scripts can use.
local Ascend = exports['ascend-base']:GetCoreObject({ 'Functions', 'Commands' })

---@type string[]
local words = {}

for weather in pairs(Config.Weathers) do
    words[#words + 1] = weather:lower()
end

table.sort(words)

local weatherList = table.concat(words, ', ')

---@param source number 0: the console
---@param text string
---@param kind? 'success' | 'error'
local function reply(source, text, kind)
    if source == 0 then return print(text) end

    Ascend.Functions.Notify(source, text, kind or 'success')
end

-- What an admin can do -----------------------------------------------------------------------------

---@param source number
---@param weather string
local function changeWeather(source, weather)
    if not World.setWeather(weather) then
        return reply(source, Lang:t('weather.invalid', { types = weatherList }), 'error')
    end

    reply(source, Lang:t('weather.willchangeto', { value = weather:lower() }))
end

---@param source number
---@param hour number | string
---@param minute? number | string
---@param text? string
local function changeTime(source, hour, minute, text)
    if not World.setTime(hour, minute) then
        return reply(source, Lang:t(Config.RealTime and 'time.real' or 'time.invalid'), 'error')
    end

    reply(source, text or Lang:t('time.change', { value = ('%02d:%02d'):format(World.getTime()) }))
end

---@param source number
---@param state? boolean
local function freezeTime(source, state)
    reply(source, Lang:t(World.setTimeFrozen(state) and 'time.now_frozen' or 'time.now_unfrozen'))
end

---@param source number
---@param state? boolean
local function changeDynamicWeather(source, state)
    reply(source, Lang:t(World.setWeatherDynamic(state) and 'dynamic_weather.enabled' or 'dynamic_weather.disabled'))
end

-- Commands -----------------------------------------------------------------------------------------

Ascend.Commands.Add('weather', Lang:t('help.weathercommand'), {
    { name = Lang:t('help.weathertype'), help = Lang:t('help.availableweather', { types = weatherList }) }
}, true, function(source, args)
    changeWeather(source, args[1])
end, 'admin')

Ascend.Commands.Add('freezeweather', Lang:t('help.freezeweathercommand'), {}, false, function(source)
    changeDynamicWeather(source)
end, 'admin')

Ascend.Commands.Add('time', Lang:t('help.timecommand'), {
    { name = Lang:t('help.timehname'), help = Lang:t('help.timeh') },
    { name = Lang:t('help.timemname'), help = Lang:t('help.timem') }
}, false, function(source, args)
    local hour, minute = (args[1] or ''):match('^(%d+):(%d+)$') -- 8:30 is the same as 8 30

    changeTime(source, hour or args[1], minute or args[2])
end, 'admin')

Ascend.Commands.Add('freezetime', Lang:t('help.freezecommand'), {}, false, function(source)
    freezeTime(source)
end, 'admin')

for name, hour in pairs({ morning = 9, noon = 12, evening = 18, night = 23 }) do
    Ascend.Commands.Add(name, Lang:t(('help.%scommand'):format(name)), {}, false, function(source)
        changeTime(source, hour, 0, Lang:t('time.' .. name))
    end, 'admin')
end

-- Events, for the other scripts --------------------------------------------------------------------

---@param event string
---@param command string who can type it can use the event
---@param action fun(source: number, ...: any)
local function addEvent(event, command, action)
    RegisterNetEvent('ascend-weathersync:server:' .. event, function(...)
        local player = tonumber(source) or 0 -- 0: a script of the server
        if not Ascend.Commands.IsAllowed(player, command) then return end

        action(player, ...)
    end)
end

addEvent('setWeather', 'weather', changeWeather)

addEvent('setTime', 'time', function(source, hour, minute)
    changeTime(source, hour, minute)
end)

addEvent('toggleFreezeTime', 'freezetime', freezeTime)
addEvent('toggleDynamicWeather', 'freezeweather', changeDynamicWeather)

-- Exports ------------------------------------------------------------------------------------------

exports('nextWeatherStage', World.nextWeather)
exports('setWeather', World.setWeather)
exports('getWeatherState', World.getWeather)
exports('setDynamicWeather', World.setWeatherDynamic)
exports('getDynamicWeather', World.isWeatherDynamic)

exports('setTime', World.setTime)
exports('getTime', World.getTime)
exports('setTimeFreeze', World.setTimeFrozen)
exports('getTimeFreezeState', World.isTimeFrozen)

exports('setBlackout', World.setBlackout)
exports('getBlackoutState', World.isBlackout)
