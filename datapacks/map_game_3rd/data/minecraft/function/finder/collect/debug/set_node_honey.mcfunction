##
## 采蜜大作战：设置指定节点蜂蜜等级（节点编号 0..30，等级 0..5）
## 用法：/function finder/collect/debug/set_node_honey {id:0,level:5}
##
$scoreboard players set finder.dbg.node board $(id)
$scoreboard players set finder.dbg.level board $(level)
execute unless score finder.dbg.node board matches 0..30 run return run tellraw @s ["§c[采蜜大作战调试] 节点编号必须为 0..30。"]
execute unless score finder.dbg.level board matches 0..5 run return run tellraw @s ["§c[采蜜大作战调试] 蜂蜜等级必须为 0..5。"]
execute store result storage finder:collect dbg.level int 1 run scoreboard players get finder.dbg.level board
execute store result storage finder:collect one.idx int 1 run scoreboard players get finder.dbg.node board
function minecraft:finder/collect/nodes/set_one with storage finder:collect one
tellraw @s ["§a[采蜜大作战调试] 节点 ",{"score":{"name":"finder.dbg.node","objective":"board"}}," 蜂蜜等级已设为 ",{"score":{"name":"finder.dbg.level","objective":"board"}},"。"]
