local Translations = {
    weather = {
        invalid = '天候種類の指定が間違っています。有効な種類: %{types}',
        willchangeto = '天候を %{value} にしました',
    },
    dynamic_weather = {
        enabled = '動的な天候変化が有効になりました',
        disabled = '動的な天候変化が無効になりました',
    },
    time = {
        now_frozen = '時刻を止めました',
        now_unfrozen = '時刻を再開しました',
        morning = '時刻を朝にします',
        noon = '時刻をお昼にします',
        evening = '時刻を夕方にします',
        night = '時刻を夜にします',
        change = '時刻を %{value} にしました!',
        invalid = '構文が間違っています。 /time <hour> <minute> の形式で入力してください!',
        real = '時刻は現実の時計に合わせているため、変更できません',
    },
    help = {
        weathercommand = '天候を変えます',
        weathertype = 'weathertype',
        availableweather = '有効な種類: %{types}',
        freezeweathercommand = '動的な天候変化有無を切り替えます',
        timecommand = '時刻を変えます',
        timehname = 'hours',
        timemname = 'minutes',
        timeh = '0 - 23 の間で指定',
        timem = '0 - 59 の間で指定',
        freezecommand = '時刻停止状態を切り替えます',
        morningcommand = '時刻を09:00にします',
        nooncommand = '時刻を12:00にします',
        eveningcommand = '時刻を18:00にします',
        nightcommand = '時刻を23:00にします',
    },
}

if GetConvar('qb_locale', 'en') == 'ja' then
    Lang = Locale:new({
        phrases = Translations,
        warnOnMissing = true,
        fallbackLang = Lang,
    })
end
