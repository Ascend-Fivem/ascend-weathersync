local Translations = {
    weather = {
        invalid = 'Tipo de tiempo inválido, los tipos de tiempo válidos son: %{types}',
        willchangeto = 'El tiempo cambiará a: %{value}.',
    },
    dynamic_weather = {
        enabled = 'Los cambios climáticos dinámicos ahora están habilitados.',
        disabled = 'Los cambios climáticos dinámicos ahora están deshabilitados.',
    },
    time = {
        now_frozen = 'El tiempo ahora está congelado.',
        now_unfrozen = 'El tiempo ya no se congela.',
        morning = 'El tiempo se ha establecido por la mañana.',
        noon = 'El tiempo se ha establecido por el mediodía.',
        evening = 'El tiempo se ha establecido por la tarde.',
        night = 'El tiempo se ha establecido por la noche.',
        change = 'El tiempo fue cambiado a: %{value}!',
        invalid = 'Sintaxis inválida. usar /time <hora> <minuto> en cambio!',
        real = 'La hora sigue el reloj real: no se puede cambiar.',
    },
    help = {
        weathercommand = 'Change the weather.',
        weathertype = 'weathertype',
        availableweather = 'Tipos disponibles: %{types}',
        freezeweathercommand = 'usa Enable/disable cambios dinámicos del tiempo.',
        timecommand = 'Cambiar el tiempo.',
        timehname = 'Hora',
        timemname = 'Minutos',
        timeh = 'un numero entre 0 - 23',
        timem = 'un numero entre 0 - 59',
        freezecommand = 'usa Freeze / unfreeze para detener el tiempo.',
        morningcommand = 'Establezca el tiempo para las 09:00',
        nooncommand = 'Establezca el tiempo para las 12:00',
        eveningcommand = 'Establezca el tiempo para las 18:00',
        nightcommand = 'Establezca el tiempo para las 23:00',
    },
}

if GetConvar('qb_locale', 'en') == 'es' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
