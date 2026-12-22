execute in minecraft:overworld run fill -20 3 -122 30 29 -172 air
execute in minecraft:overworld run fill 30 18 -172 -20 18 -122 minecraft:blue_ice
execute if score jumpice.settings.layers state matches 2.. in minecraft:overworld run fill 30 13 -172 -20 13 -122 minecraft:brittle_ice
execute if score jumpice.settings.layers state matches 3.. in minecraft:overworld run fill 30 8 -172 -20 8 -122 minecraft:brittle_ice

execute positioned 5 17 -147 run kill @e[type=item,distance=..30]
execute in minecraft:overworld run forceload remove 30 -122 -20 -172

function minecraft:jumpice/resetover
