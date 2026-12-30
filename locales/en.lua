local Translations = {
    weather = {
        invalid = 'Invalid weather type, valid weather types are: %{types}',
        willchangeto = 'Weather will change to: %{value}.',
    },
    dynamic_weather = {
        enabled = 'Dynamic weather changes are now enabled.',
        disabled = 'Dynamic weather changes are now disabled.',
    },
    time = {
        now_frozen = 'Time is now frozen.',
        now_unfrozen = 'Time is no longer frozen.',
        morning = 'Time set to morning.',
        noon = 'Time set to noon.',
        evening = 'Time set to evening.',
        night = 'Time set to night.',
        change = 'Time was changed to: %{value}!',
        invalid = 'Invalid syntax. Use /time <hour> <minute> instead!',
        real = "The time follows the real clock: it can't be changed.",
    },
    help = {
        weathercommand = 'Change the weather.',
        weathertype = 'weathertype',
        availableweather = 'Available types: %{types}',
        freezeweathercommand = 'Enable/disable dynamic weather changes.',
        timecommand = 'Change the time.',
        timehname = 'hours',
        timemname = 'minutes',
        timeh = 'A number between 0 - 23',
        timem = 'A number between 0 - 59',
        freezecommand = 'Freeze / unfreeze time.',
        morningcommand = 'Set the time to 09:00',
        nooncommand = 'Set the time to 12:00',
        eveningcommand = 'Set the time to 18:00',
        nightcommand = 'Set the time to 23:00',
    },
}

Lang = Lang or Locale:new({
    phrases = Translations,
    warnOnMissing = true,
})
