##
## 阳光守卫战：召唤僵尸每 8 秒召唤一只普通僵尸
##
execute if score @s sunward.zspec matches 1.. run scoreboard players remove @s sunward.zspec 1
execute unless score @s sunward.zspec matches 0 run return 0
scoreboard players set @s sunward.zspec 160
execute at @s run particle minecraft:large_smoke ~ ~0.5 ~ 0.4 0.4 0.4 0.02 8 normal
execute at @s run playsound entity.zombie.infect player @a[team=sunward] ~ ~ ~ 0.8 1.2 1
function minecraft:sunward/zombie/spawn_normal
