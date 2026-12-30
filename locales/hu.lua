local Translations = {
    weather = {
        invalid = 'Helytelen időjárás típus. Használd ezeket: %{types}',
        willchangeto = 'Az időjárás megváltozott: %{value}.',
    },
    dynamic_weather = {
        enabled = 'Dinamikus időjárás változások bekapcsolva.',
        disabled = 'Dinamikus időjárás változások kikapcsolva.',
    },
    time = {
        now_frozen = 'Idő leállítva.',
        now_unfrozen = 'Idő elindítva',
        morning = 'Idő reggelre állítva.',
        noon = 'Idő délre állítva.',
        evening = 'Idő estére állítva.',
        night = 'Idő éjszakára állítva.',
        change = 'Idő megváltoztatva: %{value}!',
        invalid = 'Rossz szintaktika, használd ezt: /time <hour> <minute> !',
        real = 'Az idő a valós órát követi, nem lehet megváltoztatni.',
    },
    help = {
        weathercommand = 'Időjárás megváltoztatása.',
        weathertype = 'időjárás típus.',
        availableweather = 'Időjárás típusok: %{types}',
        freezeweathercommand = 'Be/Kikapcsolása a Dinamikus időjárás változásoknak',
        timecommand = 'Idő megváltoztatása.',
        timehname = 'óra',
        timemname = 'perc',
        timeh = 'Egy szám 0 - 23 között',
        timem = 'Egy szám 0 - 59 között',
        freezecommand = 'Idő leállít/elindít.',
        morningcommand = 'Idő megváltoztatva: 09:00',
        nooncommand = 'Idő megváltoztatva: 12:00',
        eveningcommand = 'Idő megváltoztatva: 18:00',
        nightcommand = 'Idő megváltoztatva: 23:00',
    },
}

if GetConvar('qb_locale', 'en') == 'hu' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
