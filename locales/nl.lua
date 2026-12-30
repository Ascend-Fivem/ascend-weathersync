local Translations = {
    weather = {
        invalid = 'Ongeldig weertype, geldige weertypes zijn: %{types}',
        willchangeto = 'Het weer verandert in: %{value}.',
    },
    dynamic_weather = {
        enabled = 'Dynamische weersveranderingen zijn nu ingeschakeld.',
        disabled = 'Dynamische weersveranderingen zijn nu uitgeschakeld.',
    },
    time = {
        now_frozen = 'De tijd is bevroren.',
        now_unfrozen = 'De tijd is niet langer bevroren.',
        morning = 'Tijd ingesteld op ochtend.',
        noon = 'Tijd ingesteld op middag.',
        evening = 'Tijd ingesteld op avond.',
        night = 'Tijd ingesteld op nacht.',
        change = 'De tijd is veranderd in: %{value}!',
        invalid = 'Ongeldige commando. gebruik /time <uur> <minuut> !',
        real = 'De tijd volgt de echte klok en kan niet worden veranderd.',
    },
    help = {
        weathercommand = 'Verander het weer.',
        weathertype = 'weertype',
        availableweather = 'Beschikbare typen: %{types}',
        freezeweathercommand = 'Dynamische weersveranderingen in-/uitschakelen.',
        timecommand = 'Verander de tijd.',
        timehname = 'uren',
        timemname = 'minuten',
        timeh = 'Een getal tussen 0 - 23',
        timem = 'Een getal tussen 0 - 59',
        freezecommand = 'Tijd bevriezen / ontdooien.',
        morningcommand = 'Zet de tijd op 09:00',
        nooncommand = 'Zet de tijd op 12:00',
        eveningcommand = 'Zet de tijd op 18:00',
        nightcommand = 'Zet de tijd op 23:00',
    },
}

if GetConvar('qb_locale', 'en') == 'nl' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
