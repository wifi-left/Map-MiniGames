##
## 幽匿潜行：死亡 3 秒后在起点满血复活（执行者为玩家）
##
tag @s remove sculk.dead
scoreboard players reset @s sculk.respawn
gamemode adventure @s
execute in minecraft:overworld run tp @s -400 -47 193 -45 0
execute in minecraft:overworld run spawnpoint @s -400 -47 193 -45 0
effect clear @s
effect give @s minecraft:resistance 2 25 true
function player:full_health
title @s title {text:"已复活",color:"green",bold:true}
title @s subtitle {text:"已返回起点",color:"yellow"}
execute at @s run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.5 1
