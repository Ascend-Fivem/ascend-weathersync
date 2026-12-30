local Translations = {
    weather = {
        invalid = 'Neteisingas orų tipas, galimi orų tipai: %{types}',
        willchangeto = 'Orai pasikeis į: %{value}.',
    },
    dynamic_weather = {
        enabled = 'Dinaminis orų keitimasis įjungtas.',
        disabled = 'Dinaminis orų keitimasis išjungtas.',
    },
    time = {
        now_frozen = 'Laikas sustabdytas.',
        now_unfrozen = 'Laikas nebe sustojęs.',
        morning = 'Nustatytas ryto laikas.',
        noon = 'Nustatytas pietų laikas.',
        evening = 'Nustatytas vakaro laikas.',
        night = 'Nustatytas nakties laikas.',
        change = 'Laikas nustatytas į: %{value}!',
        invalid = 'Neteisinga sintaksė. Naudokite /time <valanda> <minutė>!',
        real = 'Laikas atitinka tikrą laikrodį, jo pakeisti negalima.',
    },
    help = {
        weathercommand = 'Orų nustatymas.',
        weathertype = 'orų tipas',
        availableweather = 'Galimi tipai: %{types}',
        freezeweathercommand = 'Orų keitimosi nustatymas.',
        timecommand = 'Laiko nustatymas.',
        timehname = 'valandos',
        timemname = 'minutės',
        timeh = 'Skaičius tarp 0 - 23',
        timem = 'Skaičius tarp 0 - 59',
        freezecommand = 'Laiko sustabdymas.',
        morningcommand = 'Laikas nustatytas į 09:00',
        nooncommand = 'Laikas nustatytas į 12:00',
        eveningcommand = 'Laikas nustatytas į 18:00',
        nightcommand = 'Laikas nustatytas į 23:00',
    },
}

if GetConvar('qb_locale', 'en') == 'lt' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
