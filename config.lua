Config = {}

-- The weather ---------------------------------------------------------------------------------------

Config.StartWeather = 'EXTRASUNNY' -- when the server starts
Config.DynamicWeather = true       -- the weather changes by itself. /freezeweather turns it on and off
Config.NewWeatherTimer = 10        -- minutes between two changes
Config.WeatherChangeTime = 20      -- seconds to go from one weather to the next

-- The word to type after /weather, then the name of the weather in GTA VI.
-- All the names: https://getzexm.com/docs/weather/ (there is no snow in GTA VI)
Config.Weathers = {
    EXTRASUNNY = 'am_sunny',
    CLEAR = 'am_clear',
    NEUTRAL = 'am_highpressure',
    SMOG = 'am_haze',
    FOGGY = 'am_fog',
    THICKFOG = 'am_veryfoggy',
    OVERCAST = 'overcast',
    CLOUDS = 'am_clouds',
    CLEARING = 'am_mixed_heavy',
    DRIZZLE = 'drizzle',
    RAIN = 'rain',
    HEAVYRAIN = 'am_heavyrain',
    THUNDER = 'thunderstorm',
    TROPICALSTORM = 'am_tropical_storm',
    HURRICANE = 'hurricane',
    HAIL = 'hail',
    SANDSTORM = 'sandstorm',
}

-- What can come after each weather. Written twice: twice as likely. A weather that is not here is followed by CLEAR.
Config.NextWeathers = {
    EXTRASUNNY = { 'CLEARING', 'CLEARING', 'CLEARING', 'OVERCAST', 'OVERCAST' },
    CLEAR = { 'CLEARING', 'CLEARING', 'CLEARING', 'OVERCAST', 'OVERCAST' },
    CLOUDS = { 'CLEARING', 'CLEARING', 'CLEARING', 'OVERCAST', 'OVERCAST' },
    CLEARING = { 'FOGGY', 'FOGGY', 'CLOUDS', 'CLEAR', 'EXTRASUNNY', 'SMOG' },
    OVERCAST = { 'RAIN', 'CLOUDS', 'CLEAR', 'EXTRASUNNY', 'SMOG', 'FOGGY' },
    RAIN = { 'CLEARING' },
    THUNDER = { 'CLEARING' },
}

-- The time ------------------------------------------------------------------------------------------

Config.StartHour = 8      -- when the server starts, 0 to 23
Config.FreezeTime = false -- true: the clock is stopped when the server starts. /freezetime turns it on and off
Config.TimeRate = 0.5     -- minutes of the game for each real second. 0.5: a day lasts 48 minutes, 0.25: 96 minutes

Config.RealTime = false   -- true: the same time as in real life. Nobody can change it then
Config.RealTimeOffset = 0 -- hours to add to the clock of the PC of the server
