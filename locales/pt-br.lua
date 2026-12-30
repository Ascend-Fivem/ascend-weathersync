local Translations = {
    weather = {
        invalid = 'Tipo de clima inválido, os tipos de clima válidos são: %{types}',
        willchangeto = 'O clima mudará para: %{value}.',
    },
    dynamic_weather = {
        enabled = 'As mudanças dinâmicas de clima agora estão habilitadas.',
        disabled = 'As mudanças dinâmicas de clima agora estão desabilitadas.',
    },
    time = {
        now_frozen = 'O tempo está congelado agora.',
        now_unfrozen = 'O tempo não está mais congelado.',
        morning = 'O horário foi definido para a manhã.',
        noon = 'O horário foi definido para o meio-dia.',
        evening = 'O horário foi definido para a tarde.',
        night = 'O horário foi definido para a noite.',
        change = 'O horário foi alterado para: %{value}!',
        invalid = 'Sintaxe inválida. Use /time <hora> <minuto> em vez disso!',
        real = 'O horário segue o relógio real: não pode ser alterado.',
    },
    help = {
        weathercommand = 'Mude o clima.',
        weathertype = 'tipoDeClima',
        availableweather = 'Tipos disponíveis: %{types}',
        freezeweathercommand = 'Ative / desative as mudanças dinâmicas de clima.',
        timecommand = 'Mude o horário.',
        timehname = 'horas',
        timemname = 'minutos',
        timeh = 'Um número entre 0 - 23',
        timem = 'Um número entre 0 - 59',
        freezecommand = 'Congele / descongele o tempo.',
        morningcommand = 'Defina o horário para 09:00',
        nooncommand = 'Defina o horário para 12:00',
        eveningcommand = 'Defina o horário para 18:00',
        nightcommand = 'Defina o horário para 23:00',
    },
}

if GetConvar('qb_locale', 'en') == 'pt-br' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
