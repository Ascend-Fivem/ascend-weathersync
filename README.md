# ascend-weather

The weather and the time of the server for `ascend-base`, on ZexM. Every player has the same, those who arrive later too: ZexM sends them.

It only needs `ascend-base`, started before it:

```cfg
ensure ascend-weather
```

## Commands

For the admins, in the game or in the console of the server.

| Command | What |
|---|---|
| `/weather <type>` | Changes the weather: `clear`, `rain`, `thunder`... |
| `/freezeweather` | Stops or restarts the changes of weather |
| `/time <hour> <minute>` | Changes the time: `/time 8`, `/time 8 30` or `/time 8:30` |
| `/freezetime` | Stops or restarts the clock |
| `/morning`, `/noon`, `/evening`, `/night` | 9:00, 12:00, 18:00, 23:00 |

The weather and the time of `/admin` work with it: a weather chosen there stays as long as the others.

## Settings

All in `config.lua`:

- **Weathers**: the words of `/weather`, with the name of each one in GTA VI. The full list is on https://getzexm.com/docs/weather/.
- **NextWeathers**: what can come after each weather, and with what chance.
- **NewWeatherTimer**: the minutes between two changes.
- **TimeRate**: how fast the time goes.
- **RealTime**: the same time as in real life, from the clock of the PC of the server. No key and no website needed.

## What GTA VI cannot do

- **Snow**: `SNOW`, `BLIZZARD`, `SNOWLIGHT`, `XMAS` and `HALLOWEEN` don't exist. New ones are there: `THICKFOG`, `DRIZZLE`, `HEAVYRAIN`, `TROPICALSTORM`, `HURRICANE`, `HAIL`, `SANDSTORM`.
- **Blackout**: ZexM has nothing to turn off the lights of the city, so there is no `/blackout`. `setBlackout` and `getBlackoutState` stay, for the scripts that ask for it, but nothing changes on the screen.

## For your scripts

Server. The old name, `exports['ascend-weathersync']`, works too.

| Export | Answer |
|---|---|
| `setWeather(type)` | `true` if this type is in `Config.Weathers` |
| `getWeatherState()` | the type, in capital letters |
| `nextWeatherStage()` | goes to the next weather |
| `setDynamicWeather(state)`, `getDynamicWeather()` | `true` if the weather changes by itself |
| `setTime(hour, minute)` | `true` if it is done, always `false` with `RealTime` |
| `getTime()` | the hour, then the minute |
| `setTimeFreeze(state)`, `getTimeFreezeState()` | `true` if the clock is stopped |
| `setBlackout(state)`, `getBlackoutState()` | `true` during a blackout |

Without a state, those that take one do the opposite of now.

Events of the server, for a player who has the right to the command, or for a server script: `ascend-weathersync:server:setWeather`, `:setTime`, `:toggleFreezeTime`, `:toggleDynamicWeather`.

Events of the client: `ascend-weathersync:client:DisableSync` keeps one player at 18:00, in a house for example, and `ascend-weathersync:client:EnableSync` gives them the time of the server again. Their weather stays the one of the server.

# License

    ascend Framework
    Copyright (C) 2021 Joshua Eger

    This program is free software: you can redistribute it and/or modify
    it under the terms of the GNU General Public License as published by
    the Free Software Foundation, either version 3 of the License, or
    (at your option) any later version.

    This program is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
    GNU General Public License for more details.

    You should have received a copy of the GNU General Public License
    along with this program.  If not, see <https://www.gnu.org/licenses/>
