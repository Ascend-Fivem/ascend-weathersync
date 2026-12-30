fx_version 'cerulean'
game 'gta6'
lua54 'yes'

name 'ascend-weather'
author 'Sanyo'
description 'The weather and the time of the server for ascend-base on ZexM'
version '2.0.0'

-- Its name on FiveM: exports['ascend-weathersync'] still works.
provide 'ascend-weathersync'

shared_scripts {
    '@ascend-base/shared/locale.lua',
    'locales/en.lua', -- keep first: the other languages fall back on it
    'locales/*.lua',
    'config.lua'
}

server_scripts {
    'server/world.lua', -- keep first: it makes the World table the other file uses
    'server/main.lua'
}

client_script 'client/main.lua'

dependency 'ascend-base'
