
title @a[team=jumpice] title {bold:true,color:"aqua",text:"踩踩冰大作战"}
title @a[team=jumpice] subtitle {text:"游戏即将开始！"}

tellraw @s ["\n ",{bold:true,color:"aqua",text:"踩踩冰大作战"},{text:"：",color:gold},{text:"在冰上跳跃以踩碎冰！让敌人全部掉下去！按下潜行时跳跃造成更重的破坏效果！",color:white},"\n\n\u00a7aPVP已启用！"]
gamemode adventure @a[gamemode=spectator,team=jumpice,tag=!GLOBAL.SPEC]

execute in minecraft:overworld run tp @a[gamemode=spectator,team=jumpice] 5 29 -147 0 90
execute in minecraft:overworld as @a[gamemode=adventure,team=jumpice] run spreadplayers 5 -147 0 20 under 24 false @s

execute as @a[gamemode=adventure,team=jumpice] run function player:full_health

# 开始逻辑

scoreboard players set jumpice.state state 2

## 缩圈：180s 后开始，每 3s 缩一圈（51x51 -> 7x7）
scoreboard players set jumpice.shrink state 0
scoreboard players set jumpice.shrink_time state 180

team modify jumpice friendlyFire true