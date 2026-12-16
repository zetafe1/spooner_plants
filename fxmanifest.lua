fx_version "cerulean"
game "rdr3"
rdr3_warning "I acknowledge that this is a prerelease build of RedM, and I am aware my resources *will* become incompatible once RedM ships."

name "spooner_plants"
author "kibukj, LeonTheCreator, zetafe1"
description "Plant placement spooner for RedM with a PropInstanceList ymap export"
repository "https://github.com/zetafe1/spooner_plants"

dependency "uiprompt"

ui_page "ui/index.html"

files {
	"ui/index.html",
	"ui/style.css",
	"ui/rdr3.css",
	"ui/script.js",
	"ui/keyboard.ttf",
	"ui/chineserocks.ttf"
}

shared_scripts {
	"config.lua"
}

server_scripts {
	"server.lua"
}

client_script "@uiprompt/uiprompt.lua"

client_scripts {
	"data/rdr3/bones.lua",
	"data/rdr3/plants.lua",
	"data/rdr3/peds.lua",
	"slaxml.lua",
	"client.lua"
}
