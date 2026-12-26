##
## 阳光守卫战：牧师精英每 5.75 秒给 6 格内最多 10 只僵尸增加 8 护盾
##
execute if score @s sunward.zspec matches 1.. run scoreboard players remove @s sunward.zspec 1
execute unless score @s sunward.zspec matches 0 run return 0
scoreboard players set @s sunward.zspec 115
execute at @s as @e[tag=sunward.zombie,distance=..6,sort=nearest,limit=10] run function minecraft:sunward/zombie/give_shield
execute at @s run particle minecraft:happy_villager ~ ~1 ~ 0.5 0.3 0.5 0.02 6 normal
execute at @s run playsound block.note_block.pling player @a[team=sunward] ~ ~ ~ 0.6 1.8 1
