local Translations = {
    weather = {
        invalid = 'Type de météo invalide, les types de météo valides sont : %{types}',
        willchangeto = 'La météo vas changer à : %{value}.',
    },
    dynamic_weather = {
        enabled = 'Changement dynamique de la météo activé',
        disabled = 'Changement dynamique de la météo désactiver',
    },
    time = {
        now_frozen = 'Le temps est maintenant figé',
        now_unfrozen = "Le temps n'es plus figé",
        morning = 'Le temps a été mis au matin',
        noon = 'Le temps a été mis au midi',
        evening = "Le temps a été mis a l'après-midi",
        night = 'Le temps a été mis au soir',
        change = 'Le temps a été changé à : %{value} !',
        invalid = 'Erreur : Mauvaise syntaxe. Utiliser /time <heure> <minute> à la place!',
        real = "L'heure suit l'horloge réelle : elle ne peut pas être changée.",
    },
    help = {
        weathercommand = 'Changer la météo.',
        weathertype = 'Types de météo',
        availableweather = 'Types de météo possible : %{types}',
        freezeweathercommand = 'Active/désactive le changement de temps dynamique.',
        timecommand = 'Changer le temps.',
        timehname = 'heures',
        timemname = 'minutes',
        timeh = 'Un nombre entre 0 - 23',
        timem = 'Un nombre entre 0 - 59',
        freezecommand = 'gèle / dégèle le temps.',
        morningcommand = 'Met le temps à 09:00',
        nooncommand = 'Met le temps à 12:00',
        eveningcommand = 'Met le temps à 18:00',
        nightcommand = 'Met le temps à 23:00',
    },
}

if GetConvar('qb_locale', 'en') == 'fr' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
