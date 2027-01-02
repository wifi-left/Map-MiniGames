##
## 兽圈争霸：阶段一击倒 3 秒后在我方队伍出生点满血复活（执行者=玩家）
##
execute unless score ranch.state state matches 3 run return 0
execute unless entity @s[team=ranch.red,tag=ranch.dead] unless entity @s[team=ranch.blue,tag=ranch.dead] run return 0
tag @s remove ranch.dead
tag @s remove ranch.protect
scoreboard players reset @s ranch.t
clear @s
effect clear @s
execute if entity @s[team=ranch.red] in minecraft:overworld run function minecraft:ranch/tp/p1_red
execute if entity @s[team=ranch.blue] in minecraft:overworld run function minecraft:ranch/tp/p1_blue
gamemode adventure @s
function player:full_health
function minecraft:ranch/items/give_weapon
function minecraft:ranch/items/give_stealth_armor
scoreboard players operation @s ranch.t = ranch.cfg.protect_ticks board
tag @s add ranch.protect
title @s title {text:"已复活",color:"green",bold:true}
title @s subtitle {text:"获得短暂保护",color:"gray"}
execute at @s run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.5 1
