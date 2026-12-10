##
## 躲猫猫：节点指南针 - 在全部未点亮的启用节点放置标记，保留最近的一个
## 以玩家为 @s 执行
##
kill @e[tag=hide.nodemark]
execute if score hide.e1 board matches 1 if score hide.l1 board matches 0 run function hideseek/supply/node_mark_one with storage hideseek:map nodes[0]
execute if score hide.e2 board matches 1 if score hide.l2 board matches 0 run function hideseek/supply/node_mark_one with storage hideseek:map nodes[1]
execute if score hide.e3 board matches 1 if score hide.l3 board matches 0 run function hideseek/supply/node_mark_one with storage hideseek:map nodes[2]
execute if score hide.e4 board matches 1 if score hide.l4 board matches 0 run function hideseek/supply/node_mark_one with storage hideseek:map nodes[3]
execute if score hide.e5 board matches 1 if score hide.l5 board matches 0 run function hideseek/supply/node_mark_one with storage hideseek:map nodes[4]
execute if score hide.e6 board matches 1 if score hide.l6 board matches 0 run function hideseek/supply/node_mark_one with storage hideseek:map nodes[5]
execute at @s as @e[tag=hide.nodemark,sort=nearest,limit=1] run tag @s add hide.nodemark.target
kill @e[tag=hide.nodemark,tag=!hide.nodemark.target]
execute unless entity @e[tag=hide.nodemark.target,limit=1] run return run tellraw @s [{"text":"[躲猫猫] 已经没有可指向的节点了。","color":"gray"}]
function hideseek/supply/node_compass_give
