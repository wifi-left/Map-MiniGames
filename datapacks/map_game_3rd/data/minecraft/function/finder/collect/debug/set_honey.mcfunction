##
## 采蜜大作战：批量设置全部节点蜂蜜等级（0..5）
## 用法：/function finder/collect/debug/set_honey {level:5}
##
$scoreboard players set finder.dbg.level board $(level)
execute unless score finder.dbg.level board matches 0..5 run scoreboard players set finder.dbg.level board 0
execute store result storage finder:collect dbg.level int 1 run scoreboard players get finder.dbg.level board
scoreboard players set finder.n.set.idx board 0
execute store result storage finder:collect loop.idx int 1 run scoreboard players get finder.n.set.idx board
function minecraft:finder/collect/nodes/set_loop with storage finder:collect loop
tellraw @s ["§a[采蜜大作战调试] 已批量设置节点蜂蜜等级为 ",{"score":{"name":"finder.dbg.level","objective":"board"}},"。"]
