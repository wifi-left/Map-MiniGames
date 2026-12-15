execute if score jumpice.state state matches 2..99 run function minecraft:jumpice/shrink/tick
execute if score jumpice.state state matches 2..99 run function minecraft:jumpice/testfor_over
effect give @a[gamemode=adventure,team=jumpice] resistance 5 25 true
