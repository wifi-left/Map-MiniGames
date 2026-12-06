##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
scoreboard players set temp board 0
execute as @e[type=item,tag=bw.gen.item,distance=0..3,nbt={Item:{id:"minecraft:diamond"}}] run function fix:bw/count_add

function fix:bw/dmspan

