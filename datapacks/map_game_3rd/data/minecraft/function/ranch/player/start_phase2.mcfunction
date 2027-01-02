##
## 兽圈争霸：阶段二开局玩家自身初始化（执行者=玩家）
##
tag @s remove ranch.dead
tag @s remove ranch.protect
scoreboard players reset @s ranch.t
clear @s
effect clear @s
gamemode adventure @s
function player:full_health
function minecraft:ranch/items/give_peace_armor
effect give @s minecraft:resistance 2 25 true
title @s title {text:"阶段二：怪物对决！",color:"gold",bold:true}
title @s subtitle {text:"双方捕获怪在竞技场决一胜负！",color:"yellow"}
tellraw @s ["\n§6[兽圈争霸] §e阶段一结束！\n§7捕获数：§c红 ",{"score":{"name":"ranch.captured.red","objective":"board"}}," §9蓝 ",{"score":{"name":"ranch.captured.blue","objective":"board"}},"\n§e阶段二开始，双方捕获怪将在竞技场对决！"]
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 2 1
