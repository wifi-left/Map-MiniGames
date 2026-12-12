execute in minecraft:overworld run forceload add 30 -176 -20 -226
execute in minecraft:overworld if loaded 30 18 -176 run return run function minecraft:pigfight/reset
schedule function minecraft:pigfight/try_reset 1s