local Translations = {
    weather = {
        invalid = 'Tipo de clima inválido, os tipos de clima válidos são: %{types}',
        willchangeto = 'Clima alterado para: %{value}.',
    },
    dynamic_weather = {
        enabled = 'Alterações de clima dinâmico ativado.',
        disabled = 'Alterações de clima dinâmico desativado.',
    },
    time = {
        now_frozen = 'Tempo congelado.',
        now_unfrozen = 'Tempo descongelado.',
        morning = 'Tempo definido para manhã.',
        noon = 'Tempo definido para meio-dia.',
        evening = 'Tempo definido para tarde.',
        night = 'Tempo definido para noite.',
        change = 'Tempo mudado para: %{value}!',
        invalid = 'Sintaxe inválida. Usa /time <hora> <minuto>!',
        real = 'A hora segue o relógio real: não pode ser alterada.',
    },
    help = {
        weathercommand = 'Alterar o clima.',
        weathertype = 'weathertype',
        availableweather = 'Climas disponíveis: %{types}',
        freezeweathercommand = 'Ativar/Desativar as alterações dinâmicas de clima.',
        timecommand = 'Alterar o tempo.',
        timehname = 'horas',
        timemname = 'minutos',
        timeh = 'Um número entre 0 - 23',
        timem = 'Um número entre 0 - 59',
        freezecommand = 'Congelar / Descongelar o tempo.',
        morningcommand = 'Definir o tempo para 09:00',
        nooncommand = 'Definir o tempo para 12:00',
        eveningcommand = 'Definir o tempo para 18:00',
        nightcommand = 'Definir o tempo para 23:00',
    },
}

if GetConvar('qb_locale', 'en') == 'pt' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
