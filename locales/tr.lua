local Translations = {
    weather = {
        invalid = 'Geçersiz hava durumu türü, geçerli hava durumu türleri: %{types}',
        willchangeto = 'Hava durumu %{value} olarak değişecek.',
    },
    dynamic_weather = {
        enabled = 'Dinamik hava durumu değişiklikleri artık etkinleştirildi.',
        disabled = 'Dinamik hava durumu değişiklikleri artık devre dışı.',
    },
    time = {
        now_frozen = 'Zaman şimdi dondu.',
        now_unfrozen = 'Zaman artık donmuş değil.',
        morning = 'Saat sabaha ayarlandı.',
        noon = 'Saat öğleye ayarlandı.',
        evening = 'Saat akşama ayarlandı.',
        night = 'Saat geceye ayarlandı.',
        change = 'Zaman değişti: %{value}!',
        invalid = 'Geçersiz komut. Yerine /time <saat> <dakika> kullan!',
        real = 'Zaman gerçek saati takip ediyor, değiştirilemez.',
    },
    help = {
        weathercommand = 'Havayı değiştir.',
        weathertype = 'havatipi',
        availableweather = 'Mevcut tipler: %{types}',
        freezeweathercommand = 'Dinamik hava durumu değişikliklerini etkinleştir/devre dışı bırak.',
        timecommand = 'Zamanı değiştir.',
        timehname = 'saat',
        timemname = 'dakika',
        timeh = '0 - 23 arasında bir sayı',
        timem = '0 - 59 arasında bir sayı',
        freezecommand = 'Zamanı dondur / çöz.',
        morningcommand = "Saati 09:00'a ayarlayın",
        nooncommand = "Saati 12:00'ye ayarla",
        eveningcommand = "Saati 18:00'e ayarla",
        nightcommand = "Saati 23:00'e ayarla",
    },
}

if GetConvar('qb_locale', 'en') == 'tr' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
