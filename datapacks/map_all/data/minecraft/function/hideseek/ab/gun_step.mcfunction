##
## 躲猫猫：枪械射线步进（以射线 marker 为 @s，执行位置为当前弹道点）
## 每步 1 格，共 24 格；先判定墙体，再判定 2 格内的动物。
##
execute unless block ~ ~ ~ #minecraft:replaceable run return run function hideseek/ab/gun_stop
scoreboard players set hide.rayhit board 0
execute at @s as @a[team=hide.play.ani,gamemode=adventure,distance=..2.0] run function hideseek/ab/gun_hit {dmg:12}
execute if score hide.rayhit board matches 1 run return run function hideseek/ab/gun_stop
particle minecraft:dust{color:[0.5d,1d,0.835d],scale:1} ~ ~ ~ 0 0 0 0.05 1 normal
scoreboard players remove @s hide.ray 1
execute if score @s hide.ray matches 1.. run tp @s ^ ^ ^1
execute at @s if score @s hide.ray matches 1.. run function hideseek/ab/gun_step
