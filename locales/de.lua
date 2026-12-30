local Translations = {
    weather = {
        invalid = 'Ungültiger Wettertyp, gültige Wettertypen sind: %{types}',
        willchangeto = 'Das Wetter wechselt zu: %{value}.',
    },
    dynamic_weather = {
        enabled = 'Dynamische Wetteränderungen sind jetzt aktiviert.',
        disabled = 'Dynamische Wetteränderungen sind nun deaktiviert.',
    },
    time = {
        now_frozen = 'Die Zeit ist jetzt eingefroren.',
        now_unfrozen = 'Die Zeit ist nicht mehr eingefroren.',
        morning = 'Zeit auf Morgen eingestellt.',
        noon = 'Zeit auf Mittag eingestellt.',
        evening = 'Zeit auf Abend eingestellt.',
        night = 'Zeit auf Nacht eingestellt.',
        change = 'Die Zeit wurde geändert auf: %{value} Uhr!',
        invalid = 'Ungültige Syntax. Benutze stattdessen /time <hour> <minute> !',
        real = 'Die Zeit folgt der echten Uhr und kann nicht geändert werden.',
    },
    help = {
        weathercommand = 'Das Wetter ändern.',
        weathertype = 'Wettertyp',
        availableweather = 'Gültige Wettertypen: %{types}',
        freezeweathercommand = 'Aktivieren/Deaktivieren der dynamischen Wetteränderungen.',
        timecommand = 'Uhrzeit ändern.',
        timehname = 'Stunden',
        timemname = 'Minuten',
        timeh = 'Eine Zahl zwischen 0 - 23',
        timem = 'Eine Zahl zwischen 0 - 59',
        freezecommand = 'Uhrzeit Einfrieren/Auftauen.',
        morningcommand = 'Uhrzeit auf 09:00 Uhr einstellen',
        nooncommand = 'Uhrzeit auf 12:00 Uhr einstellen',
        eveningcommand = 'Uhrzeit auf 18:00 Uhr einstellen',
        nightcommand = 'Uhrzeit auf 23:00 Uhr einstellen',
    },
}

if GetConvar('qb_locale', 'en') == 'de' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
