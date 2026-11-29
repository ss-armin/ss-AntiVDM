fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'ss-armin'
description 'Anti Vehicle Deathmatch (VDM) - protection, detection, Discord logs and strikes for every framework'
version '2.0.0'
repository 'https://github.com/ss-armin/ss-AntiVDM'

shared_scripts {
    'config.lua',
    'locales/*.lua',
    'shared/locale.lua',
}

client_scripts {
    'client/notify.lua',
    'client/main.lua',
}

server_scripts {
    'server/config.lua',
    'server/main.lua',
    'server/version.lua',
}
