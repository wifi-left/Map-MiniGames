execute in minecraft:overworld run forceload add 30 -122 -20 -172
execute in minecraft:overworld if loaded 5 17 -147 run return run function minecraft:jumpice/reset
schedule function minecraft:jumpice/try_reset 1s