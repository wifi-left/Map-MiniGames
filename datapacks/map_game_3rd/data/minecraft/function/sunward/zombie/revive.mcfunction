##
## 阳光守卫战：重生精英首次死亡复活（50% 最大生命）
##
data modify entity @s data.sunward.zrevive set value 1
execute store result score #sunward.d.maxhp temp run data get entity @s data.sunward.maxhp
scoreboard players operation #sunward.d.maxhp temp /= sunward.c.2 board
execute store result entity @s data.sunward.hp int 1 run scoreboard players get #sunward.d.maxhp temp
execute at @s run particle minecraft:happy_villager ~ ~0.8 ~ 0.35 0.35 0.35 0.02 10 normal
execute at @s run playsound entity.zombie.infect player @a[team=sunward] ~ ~ ~ 1 1 0
function minecraft:sunward/zombie/refresh_name
