execute in minecraft:overworld run forceload add 2 -284 52 -234
execute in minecraft:overworld if loaded 2 7 -284 run return run function minecraft:colorstorm/reset
schedule function minecraft:colorstorm/try_reset 1s
