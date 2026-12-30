local Translations = {
    weather = {
        invalid = 'Ugyldig vejrtype, typer du kan bruge er: %{types}',
        willchangeto = 'Vejret vil ændre sig til: %{value}.',
    },
    dynamic_weather = {
        enabled = 'Dynamisk vejr er nu slået til.',
        disabled = 'Dynamisk vejr er slået fra.',
    },
    time = {
        now_frozen = 'Tiden er nu sat på pause.',
        now_unfrozen = 'Tiden er ikke længere sat på pause.',
        morning = 'Tiden er sat til om morgenen.',
        noon = 'Tiden er sat til eftermiddag.',
        evening = 'Tiden er sat til aften.',
        night = 'Tiden er sat til nat.',
        change = 'Tiden er ændret til: %{value}!',
        invalid = 'Ugyldig syntax. Brug /time <time> <minut> istedet!',
        real = 'Tiden følger det rigtige ur og kan ikke ændres.',
    },
    help = {
        weathercommand = 'Ændre vejr.',
        weathertype = 'vejrtype',
        availableweather = 'Mulige typer: %{types}',
        freezeweathercommand = 'Slå til/fra dynamiske vejr ændringer.',
        timecommand = 'Ændre tiden.',
        timehname = 'timer',
        timemname = 'minutter',
        timeh = 'Et nummer mellem 0 - 23',
        timem = 'Et nummer mellem 0 - 59',
        freezecommand = 'Stop / kør tiden.',
        morningcommand = 'Sæt tiden til 09:00',
        nooncommand = 'Sæt tiden til 12:00',
        eveningcommand = 'Sæt tiden til 18:00',
        nightcommand = 'Sæt tiden til 23:00',
    },
}

if GetConvar('qb_locale', 'en') == 'da' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
