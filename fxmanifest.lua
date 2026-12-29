fx_version 'cerulean'
games {'gta5'}
lua54 "yes"

title 'mmo-teleports'
author "Mehdi MMO - Sweet Vibes#7561"
version '1.2.0'

---------------------------------------------------------------

client_scripts {'client.lua'}

server_scripts {'server.lua', 'vc.lua'}

shared_scripts {"config.lua", "@ox_lib/init.lua"}

dependency 'ox_lib'