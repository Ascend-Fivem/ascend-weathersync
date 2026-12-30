-- The weather and the time. ZexM keeps them and sends them to every player, those who arrive later too.
World = {}

local REAL_TIME_RATE = 1 / 60 -- minutes of the game for each real second

local isWeatherDynamic = Config.DynamicWeather
local isTimeFrozen = Config.FreezeTime
local isBlackout = false

local minutesLeft = Config.NewWeatherTimer -- before the next weather
local lastWeather -- by its name in the game

---@param state? boolean nil: the opposite of now
---@param current boolean
---@return boolean
local function toState(state, current)
    if state == nil then return not current end

    return state and true or false
end

-- The weather --------------------------------------------------------------------------------------

---@return string weather a word of Config.Weathers, or the name in the game when it is not there
function World.getWeather()
    local gameName = ZexM.GetWorldWeather() or ''

    for weather, name in pairs(Config.Weathers) do
        if name == gameName then return weather end
    end

    return gameName
end

---@param weather string a word of Config.Weathers, in small or capital letters
---@param seconds? number how long the change takes
---@return boolean isDone
function World.setWeather(weather, seconds)
    local gameName = type(weather) == 'string' and Config.Weathers[weather:upper()]
    if not gameName then return false end

    ZexM.SetWorldWeather(gameName, seconds or Config.WeatherChangeTime)

    lastWeather = gameName
    minutesLeft = Config.NewWeatherTimer

    return true
end

---@return boolean isDone
function World.nextWeather()
    local choices = Config.NextWeathers[World.getWeather()] or { 'CLEAR' }
    local weather = choices[math.random(#choices)]
    local isDone = World.setWeather(weather)

    if not isDone then
        print(('^3Config.NextWeathers: %s is not in Config.Weathers^0'):format(weather))
    end

    return isDone
end

---@return boolean
function World.isWeatherDynamic()
    return isWeatherDynamic
end

---@param state? boolean nil: the opposite of now
---@return boolean isWeatherDynamic
function World.setWeatherDynamic(state)
    isWeatherDynamic = toState(state, isWeatherDynamic)
    minutesLeft = Config.NewWeatherTimer

    return isWeatherDynamic
end

---Every minute.
local function updateWeather()
    local weather = ZexM.GetWorldWeather()

    -- Changed somewhere else, by the admin menu for example: it stays as long as the others.
    if weather ~= lastWeather then
        lastWeather = weather
        minutesLeft = Config.NewWeatherTimer

        return
    end

    if not isWeatherDynamic then return end

    minutesLeft -= 1
    if minutesLeft <= 0 then World.nextWeather() end
end

-- The time -----------------------------------------------------------------------------------------

---@return integer hour
---@return integer minute
function World.getTime()
    local hour, minute = ZexM.GetWorldTime()

    return math.floor(hour or 0), math.floor(minute or 0)
end

---@param value any
---@param max integer
---@return integer?
local function toInteger(value, max)
    local number = tonumber(value)
    number = number and math.tointeger(number)

    if number and number >= 0 and number <= max then return number end
end

---@param hour number | string 0 to 24
---@param minute? number | string 0 to 59
---@return boolean isDone
function World.setTime(hour, minute)
    local newHour, newMinute = toInteger(hour, 24), toInteger(minute or 0, 59)
    if Config.RealTime or not newHour or not newMinute then return false end

    ZexM.SetWorldTime(newHour % 24, newMinute)

    return true
end

---@return boolean
function World.isTimeFrozen()
    return isTimeFrozen
end

---@param state? boolean nil: the opposite of now
---@return boolean isTimeFrozen
function World.setTimeFrozen(state)
    isTimeFrozen = toState(state, isTimeFrozen)
    ZexM.FreezeWorldTime(isTimeFrozen)

    return isTimeFrozen
end

---The clock of the server PC. ZexM makes the minutes pass, this only corrects it.
local function followRealTime()
    local now = os.date('*t', math.floor(os.time() + Config.RealTimeOffset * 3600))
    local hour, minute = World.getTime()
    if hour == now.hour and minute == now.min then return end

    ZexM.SetWorldTime(now.hour, now.min)
end

-- The blackout -------------------------------------------------------------------------------------
-- ZexM cannot turn off the lights of the city. It is only kept for the scripts that ask for it.

---@return boolean
function World.isBlackout()
    return isBlackout
end

---@param state? boolean nil: the opposite of now
---@return boolean isBlackout
function World.setBlackout(state)
    isBlackout = toState(state, isBlackout)

    return isBlackout
end

-- Start --------------------------------------------------------------------------------------------

if not World.setWeather(Config.StartWeather, 0) then
    print(('^3Config.StartWeather: %s is not in Config.Weathers^0'):format(Config.StartWeather))
end

if GetConvar('6m_meteo_cycle', '') ~= '' then
    print('^36m_meteo_cycle in config.cfg changes the weather too: remove it, or put Config.DynamicWeather on false^0')
end

ZexM.SetWorldTimeRate(Config.RealTime and REAL_TIME_RATE or Config.TimeRate)
World.setTime(Config.StartHour)
World.setTimeFrozen(Config.FreezeTime)

if Config.RealTime then followRealTime() end

CreateThread(function()
    while true do
        Wait(60000)
        updateWeather()

        if Config.RealTime and not isTimeFrozen then followRealTime() end
    end
end)
