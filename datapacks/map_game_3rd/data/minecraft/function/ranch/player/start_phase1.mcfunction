##
## 兽圈争霸：阶段一开局玩家自身初始化（执行者=玩家）
##
gamemode adventure @s
clear @s
effect clear @s
function player:full_health
function minecraft:ranch/items/give_weapon
function minecraft:ranch/items/give_stealth_armor
tag @s remove ranch.dead
tag @s remove ranch.protect
scoreboard players reset @s ranch.t
effect give @s minecraft:resistance 2 25 true
title @s title {text:"阶段一开始！",color:"green",bold:true}
title @s subtitle {text:"把怪物击退进自家兽圈！",color:"yellow"}
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 2 1
