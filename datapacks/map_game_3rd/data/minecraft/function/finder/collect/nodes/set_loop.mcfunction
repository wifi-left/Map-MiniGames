##
## 采蜜大作战：批量设置节点蜂蜜等级循环（宏：idx）
##
execute if score finder.n.set.idx board matches 31.. run return 0
$data modify storage finder:collect work set from storage finder:collect nodes[$(idx)]
data modify storage finder:collect work.level set from storage finder:collect dbg.level
function minecraft:finder/collect/node/set_level with storage finder:collect work
scoreboard players add finder.n.set.idx board 1
execute store result storage finder:collect loop.idx int 1 run scoreboard players get finder.n.set.idx board
function minecraft:finder/collect/nodes/set_loop with storage finder:collect loop
