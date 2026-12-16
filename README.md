# Spooner Plants (RedM)

A spooner for RedM that only places plants and exports them as a ymap `PropInstanceList` for CodeX.
Fork of [kibook/spooner](https://github.com/kibook/spooner) through LeonTheCreator's Plants fork.

# Scope
- Spawn list = the 1,155 vanilla plant archetypes the game uses in its instance lists (trees, saplings, bushes, crops, rocks, debris, grass, weeds, flowers). Custom plants: type the model name and use Spawn By Name
- Place, move, rotate, snap to ground, clone, freeze, delete and attach plants; save / load plant databases
- Import / export: one format, Plants (ymap XML)
- Peds: optional, only to check plant sizes next to a ped. Off by default (`Config.EnablePedSpawn = false` in `config.lua`)

# What this version adds (Plants edition by zetafe1 / YourMAPS)
- Plants only: vehicles, propsets, pickups, the full object list, the ped option menus (models, outfits, scenarios, animations, weapons, walk styles, config flags...) and the other formats (Map Editor XML, CEntityDef ymap export, propplacer JSON, spooner DB JSON, backup) were removed; GTA V files removed
- Plants export: lodDist, InstanceLodDist, flags and ScaleRange per plant kind (tree, sapling, bush, crop, rock, debris, weed) taken from vanilla RDR2 lists, editable in `config.lua`
- Plants export: lists split every 2,000 instances (vanilla max 2,047), `CellSize` written in `PopulationGridData` like vanilla
- Plants import: reads a Plants ymap back (PropInstanceList instances: position and rotation from `InstMat`) and the `CEntityDef` entities of a normal ymap; `slaxml.lua` is now loaded by the manifest
- Permissions: admins only by default
- Old saved databases still load: their vehicles, propsets and pickups are skipped

# Tutorial
- Place your plants (Spawn menu, F)
- Open Save/Load (J) > Import/Export, choose Plants (ymap XML), click Export and copy the text
- Create a new file.ymap in CodeX, paste the content and save it in the stream folder of a map resource

# Installation
- Put the resource in your server `resources` folder and `ensure` it after `uiprompt`
- Give permissions: `exec @spooner_plants/permissions.cfg` in server.cfg. By default only `group.admin` gets access (`add_ace group.admin spooner allow`); everyone else is denied by the server (the `spooner.view` and per-action aces are checked server side). Add admins with `add_principal identifier.<id> group.admin`

# Plants export notes (RedM)
- One `PropInstanceList` per archetype (ymap flags 0, contentFlags 1088), never `CEntityDef` (vanilla plant archetypes do not render as entities in a ymap)
- List values follow vanilla lists of the same plant kind, picked from the archetype name (`Config.PlantLists`, `Config.PlantKindPatterns`). Unknown archetypes use the bush values and are printed in F8
- Instances have no collision of their own: give the ymap its own world collision (.ybn) if players must collide with them. Need the collision? YourMAPS can make it for you: open a ticket on our Discord (https://discord.gg/eSHjTc6KHW) and send the Plants XML you exported; we send back the world collision files (.ybn) for your map
- Ship the ymap in a map resource (`this_is_a_map 'yes'`), one resource per map
- Spawned plants of drawable type (.ydr: trees, rocks) have no collision while you place them

# Requirements
- [uiprompt](https://github.com/kibook/redm-uiprompt)
- CodeX by Dexyfex (https://discord.gg/codewalker)

# Credits
Kibook | (https://github.com/kibook) | Create Spooner

LeonhardGottberg | (https://discord.gg/leonthecreator) | Create the rotation matrix ouput function (Spooner fork by LeonTheCreator)

Zetafe | (https://discord.gg/eSHjTc6KHW) | Apply video how to use it; Plants edition (plants-only scope, vanilla values per plant type, Plants import, admin-only permissions)
