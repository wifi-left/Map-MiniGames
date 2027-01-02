scoreboard players set finder.max board 0
execute as @a[team=finder,tag=finder.tobecalc] run function minecraft:finder/calc/per
tag @a[team=finder] remove finder.win
execute as @a[team=finder,tag=finder.tobecalc] run function minecraft:finder/calc/is_me
