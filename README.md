# Spooner RedM Bush YMAP PropInstance

# Description
This is a Spooner version(WIP) with new export and green theme :
- Adds new ymap export options "Plants" (Compatibilty with Bush type)
- Generate the entire ymap with matrix rotation for each entity

# Tutorial 
RedM Bush Ymap PropInstance Tutorial :
- Place your bush entities and export with Plant(WIP)
- Generate the contents of the ymap file and copies it
- Create new file.ymap in CodeX and paste the content
- Save it in a stream folder

# What this version adds (Plants edition by zetafe1 / YourMAPS)
- Ymap import works again: `slaxml.lua` is loaded by the manifest and the importer reads `CEntityDef` position, rotation and flags
- Import button enabled for the Ymap format
- Plants export: lists split every 2,000 instances (vanilla max 2,047), `CellSize` written in `PopulationGridData` like vanilla
- Plants export: lodDist, InstanceLodDist, flags and ScaleRange per plant kind (tree, sapling, bush, crop, rock, debris, weed) taken from vanilla RDR2 lists, editable in `config.lua`
- Permissions: admins only by default
- Help table fixes and install notes

# Installation
- Put the resource in your server `resources` folder and `ensure` it after `uiprompt`
- Give permissions: `exec @spooner_plants/permissions.cfg` in server.cfg. By default only `group.admin` gets access (`add_ace group.admin spooner allow`); everyone else is denied by the server (the `spooner.view` and per-action aces are checked server side). Add admins with `add_principal identifier.<id> group.admin`

# Plants export notes (RedM)
- Exports a `PropInstanceList` per archetype (ymap flags 0, contentFlags 1088), never `CEntityDef`
- List values (lodDist, InstanceLodDist, flags, ScaleRange) follow vanilla lists of the same plant kind (tree, sapling, bush, crop, rock, debris, weed), picked from the archetype name; edit them in `config.lua` (`Config.PlantLists`, `Config.PlantKindPatterns`). Unknown archetypes use the bush values and are printed in F8
- Lists are split every 2,000 instances (vanilla RDR2 lists hold at most 2,047)
- Only objects are exported (peds, vehicles and pickups are skipped)
- Instances have no collision of their own: give the ymap its own world collision (.ybn) if players must collide with them
- Ship the ymap in a map resource (`this_is_a_map 'yes'`), one resource per map
- Import (Ymap format) reads the `CEntityDef` entities of a normal ymap XML back into the spooner

# More info
- No GTAV Compatibility
- Only compatible with entity type fragment.yft
- Entity type Drawable.ydr spawn with no collision(tree, rock)
- There are some small trees in fragment.yft
- List of compatible entities coming soon
- This is a WIP version, there may be crashes or glitches
- If you want to share your progress(https://discord.gg/2jBHRDavjB)

# Requirements
- [uiprompt](https://github.com/kibook/redm-uiprompt) (only required when using spooner on RedM)
- Codex (https://discord.gg/codewalker)

# Credits
Kibook | (https://github.com/kibook) | Create Spooner

LeonhardGottberg | (https://discord.gg/leonthecreator) | Create the rotation matrix ouput function (Spooner fork by LeonTheCreator)

Zetafe | (https://discord.gg/j46xvZr85q) | Apply video how to use it; Plants edition (ymap import fix, vanilla values per plant type, admin-only permissions)
