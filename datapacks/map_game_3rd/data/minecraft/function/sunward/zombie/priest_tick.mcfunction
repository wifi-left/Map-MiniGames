##
## 阳光守卫战：牧师精英每 5.75 秒给 6 格内最多 10 只僵尸增加 8 护盾
##
execute store result score #sunward.d.zspec temp run data get entity @s data.sunward.zspec
execute if score #sunward.d.zspec temp matches 1.. run scoreboard players remove #sunward.d.zspec temp 1
execute store result entity @s data.sunward.zspec int 1 run scoreboard players get #sunward.d.zspec temp
execute unless score #sunward.d.zspec temp matches 0 run return 0
data modify entity @s data.sunward.zspec set value 115
execute at @s as @e[tag=sunward.zombie,distance=..6,sort=nearest,limit=10] run function minecraft:sunward/zombie/give_shield
execute at @s run particle minecraft:happy_villager ~ ~1 ~ 0.5 0.3 0.5 0.02 6 normal
execute at @s run playsound block.note_block.pling player @a[team=sunward] ~ ~ ~ 0.6 1.8 1
