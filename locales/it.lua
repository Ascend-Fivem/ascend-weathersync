local Translations = {
    weather = {
        invalid = 'Tipo di tempo non valido, tipi di tempo validi: %{types}',
        willchangeto = 'Il tempo cambierà in: %{value}.',
    },
    dynamic_weather = {
        enabled = 'I cambiamenti climatici dinamici sono ora abilitati.',
        disabled = 'I cambiamenti climatici dinamici sono disabilitati.',
    },
    time = {
        now_frozen = 'Il tempo è congelato.',
        now_unfrozen = 'Il tempo non è più congelato.',
        morning = 'Ora cambiata in mattino.',
        noon = 'Ora cambiata in mezzogiorno.',
        evening = 'Ora cambiata in sera.',
        night = 'Ora cambiata in notte',
        change = 'Il tempo è stato cambiato in: %{value}!',
        invalid = 'Sintassi non valida. Usa /time <ore> <minuti> invece!',
        real = "L'ora segue l'orologio reale: non si può cambiare.",
    },
    help = {
        weathercommand = 'Cambia il tempo.',
        weathertype = 'tipotempo',
        availableweather = 'Tipi disponibili: %{types}',
        freezeweathercommand = 'Abilita/disabilita le modifiche meteo dinamiche.',
        timecommand = 'Cambia il tempo.',
        timehname = 'ore',
        timemname = 'minuti',
        timeh = 'Un numero tra 0 - 23',
        timem = 'Un numero tra 0 - 59',
        freezecommand = 'Congela / scongela tempo.',
        morningcommand = "Imposta l'ora a 09:00",
        nooncommand = "Imposta l'ora a  12:00",
        eveningcommand = "Imposta l'ora a  18:00",
        nightcommand = "Imposta l'ora a  23:00",
    },
}

if GetConvar('qb_locale', 'en') == 'it' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
