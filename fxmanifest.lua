fx_version 'cerulean'
game 'gta5'
lua54 'yes'
author 'sanyo'
description 'Syncs the time & weather for all players on the server and allows editing by command'
version '1.0.0'

shared_scripts {
    '@ascend-base/bridge/qb/names.lua', -- keep first
    '@ascend-base/shared/locale.lua',
    'locales/en.lua',
    'locales/*.lua',
    'config.lua'
}

server_script 'server.lua'
client_script 'client.lua'

provide 'qb-weathersync'
