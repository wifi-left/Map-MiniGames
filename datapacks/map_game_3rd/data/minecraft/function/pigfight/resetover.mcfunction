
title @a[team=pigfight] title {bold:true,color:"aqua",text:"骑兵大作战"}
title @a[team=pigfight] subtitle {text:"游戏即将开始！"}

tellraw @s ["\n ",{bold:true,color:"aqua",text:"骑兵大作战"},{text:"：",color:gold},{text:"冲锋！打败你的对手！",color:white},"\n"]
gamemode adventure @a[gamemode=spectator,team=pigfight,tag=!GLOBAL.SPEC]
team modify pigfight friendlyFire false
execute in minecraft:overworld run tp @a[gamemode=spectator,team=pigfight] 5 30 -201 0 90
execute in minecraft:overworld as @a[gamemode=adventure,team=pigfight] run spreadplayers 5 -200 10 23 under 24 false @a[sort=nearest,limit=2,team=pigfight]

execute as @a[gamemode=adventure,team=pigfight] run function player:full_health

# 开始逻辑

scoreboard players set pigfight.state state 2
scoreboard players set pigfight.time tick 6
scoreboard players set pigfight.time board 0

execute as @a[gamemode=adventure,team=pigfight] at @s run function minecraft:pigfight/back_vehicle
execute as @a[gamemode=adventure,team=pigfight] at @s run function minecraft:pigfight/give_weapon
execute as @a[gamemode=adventure,team=pigfight] at @s run function player:full_health
execute as @a[gamemode=adventure,team=pigfight] run give @s golden_apple 1