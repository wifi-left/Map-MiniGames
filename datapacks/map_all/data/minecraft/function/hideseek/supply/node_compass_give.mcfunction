##
## 躲猫猫：节点指南针 - 把选中的节点坐标写进磁石指南针并交给玩家
##
data modify storage hideseek:track pos set value {dim:"minecraft:overworld"}
execute store result score hide.tx board run data get entity @e[tag=hide.nodemark.target,limit=1] Pos[0]
execute store result score hide.ty board run data get entity @e[tag=hide.nodemark.target,limit=1] Pos[1]
execute store result score hide.tz board run data get entity @e[tag=hide.nodemark.target,limit=1] Pos[2]
execute store result storage hideseek:track pos.x int 1 run scoreboard players get hide.tx board
execute store result storage hideseek:track pos.y int 1 run scoreboard players get hide.ty board
execute store result storage hideseek:track pos.z int 1 run scoreboard players get hide.tz board
data modify storage hideseek:track pos.dim set from entity @s Dimension
clear @s compass[custom_data~{hide_use:"nodecompass"}]
function hideseek/supply/node_compass_give_item with storage hideseek:track pos
tellraw @s [{"text":"[躲猫猫] 节点指南针已生成：指针指向最近的未点亮节点。","color":"gold"}]
playsound minecraft:block.note_block.pling player @s ~ ~ ~ 1 1.2 1
kill @e[tag=hide.nodemark]
