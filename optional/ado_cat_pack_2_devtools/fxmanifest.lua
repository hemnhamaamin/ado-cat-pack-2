--[[
    ado_cat_pack_2_devtools / fxmanifest.lua

    OPTIONAL TEST HELPER - never part of the production start path.

    Start it only while testing:      ensure ado_cat_pack_2_devtools
    Remove it from the live server afterwards.  Its commands are permission
    gated and its controls never appear in normal play.

    Requires ado_cat_pack_2 to be started first (it reads AdoCat2.*).
]]

fx_version 'cerulean'
game 'rdr3'

rdr3_warning 'I acknowledge that this is a prerelease build of RedM, and I am aware my resources *will* become incompatible once RedM ships.'

author 'ADO'
description 'ado_cat_pack_2 test helper: /adocat list|show|lineup|pair|props|clear'
version '2.0.0'

shared_script '@ado_cat_pack_2/data/ado_cat2_outfits.lua'

server_scripts { 'server.lua' }
client_scripts { 'client.lua' }
