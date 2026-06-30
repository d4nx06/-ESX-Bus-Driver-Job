fx_version 'cerulean'
game 'gta5'

name 'nyvzx_busjob'
author 'nyvzx'
description 'Bus driver job with ox_lib'
version '1.0.0'

shared_scripts {
    '@es_extended/imports.lua',
    '@ox_lib/init.lua',
    'config.lua'
}

client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}

files {
    'locals/*.json'
}

lua54 'yes'
