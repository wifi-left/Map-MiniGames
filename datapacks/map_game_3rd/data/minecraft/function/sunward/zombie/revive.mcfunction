##
## 阳光守卫战：重生精英首次死亡复活（50% 最大生命）
##
scoreboard players set @s sunward.zrevive 1
scoreboard players operation @s sunward.hp = @s sunward.maxhp
scoreboard players operation @s sunward.hp /= sunward.c.2 board
execute at @s run particle minecraft:happy_villager ~ ~0.8 ~ 0.35 0.35 0.35 0.02 10 normal
execute at @s run playsound entity.zombie.infect player @a[team=sunward] ~ ~ ~ 1 1
function minecraft:sunward/zombie/refresh_name
