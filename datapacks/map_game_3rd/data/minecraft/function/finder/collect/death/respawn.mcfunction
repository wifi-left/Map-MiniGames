##
## 采蜜大作战：死亡 3 秒后在起点满血复活（执行者为玩家）
##
execute unless entity @s[tag=finder.dead] run return 0
tag @s remove finder.dead
scoreboard players reset @s finder.respawn
gamemode adventure @s
execute in minecraft:overworld run tp @s 120 -44 545 180 0
effect clear @s
function player:full_health
title @s title {text:"已复活",color:green,bold:true}
title @s subtitle {text:"已返回起点",color:yellow}
execute at @s run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.5 1
