local Translations = {
    weather = {
        invalid = 'Невірний тип погоди. Доступні типи: %{types}',
        willchangeto = 'Погода зміниться на: %{value}.',
    },
    dynamic_weather = {
        enabled = 'Динамічна зміна погоди увімкнена.',
        disabled = 'Динамічна зміна погоди вимкнена.',
    },
    time = {
        now_frozen = 'Час заморожено.',
        now_unfrozen = 'Час більше не заморожено.',
        morning = 'Час встановлено на ранок.',
        noon = 'Час встановлено на полудень.',
        evening = 'Час встановлено на вечір.',
        night = 'Час встановлено на ніч.',
        change = 'Час змінено на: %{value}!',
        invalid = 'Невірний синтаксис. Використай /time <година> <хвилина>!',
        real = 'Час відповідає реальному годиннику, його не можна змінити.',
    },
    help = {
        weathercommand = 'Змінити погоду.',
        weathertype = 'типпогоди',
        availableweather = 'Доступні типи: %{types}',
        freezeweathercommand = 'Увімкнути/вимкнути динамічну зміну погоди.',
        timecommand = 'Змінити час.',
        timehname = 'години',
        timemname = 'хвилини',
        timeh = 'Число від 0 до 23',
        timem = 'Число від 0 до 59',
        freezecommand = 'Заморозити / розморозити час.',
        morningcommand = 'Встановити час на 09:00',
        nooncommand = 'Встановити час на 12:00',
        eveningcommand = 'Встановити час на 18:00',
        nightcommand = 'Встановити час на 23:00',
    },
}

if GetConvar('qb_locale', 'en') == 'ua' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
