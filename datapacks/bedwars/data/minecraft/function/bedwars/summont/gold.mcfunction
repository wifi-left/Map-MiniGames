##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
scoreboard players set temp board 0
scoreboard players set temp1 board 0
execute as @e[type=item,tag=bw.gen.item,distance=..3,nbt={Item:{id:"minecraft:gold_ingot"}}] run function fix:bw/count_add
execute at @s as @a[tag=bw.play,gamemode=!spectator,distance=0..3] run scoreboard players add temp1 board 1
execute if score temp1 board matches ..1 run function fix:bw/gospan
execute if score temp1 board matches 2.. run function fix:bw/gogive
execute if score temp1 board matches 2.. run playsound entity.item.pickup player @a[tag=bw.play,gamemode=!spectator,distance=0..3] ~ ~ ~ 1 1 0.5

scoreboard players reset temp board


