##
## 躲猫猫：刀（近战射线步进，约 2.5 格；被实体方块阻挡；命中 2 格内的动物）
##
execute unless block ~ ~ ~ #minecraft:replaceable run return run function hideseek/ab/gun_stop
scoreboard players set hide.rayhit board 0
execute at @s as @a[team=hide.play.ani,gamemode=adventure,distance=..2.0] run function hideseek/ab/gun_hit {dmg:5}
execute if score hide.rayhit board matches 1 run return run function hideseek/ab/gun_stop
particle minecraft:crit ~ ~ ~ 0 0 0 0.05 1 normal
scoreboard players remove @s hide.ray 1
execute if score @s hide.ray matches 1.. run tp @s ^ ^ ^1
execute if score @s hide.ray matches 1.. run function hideseek/ab/knife_step
