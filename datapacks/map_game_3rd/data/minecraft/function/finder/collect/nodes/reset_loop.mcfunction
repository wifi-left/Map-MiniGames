##
## 采蜜大作战：全节点恢复空巢循环（宏：idx）
##
execute if score finder.n.reset.idx board matches 31.. run return 0
$data modify storage finder:collect work set from storage finder:collect nodes[$(idx)]
function minecraft:finder/collect/node/clear with storage finder:collect work
scoreboard players add finder.n.reset.idx board 1
execute store result storage finder:collect loop.idx int 1 run scoreboard players get finder.n.reset.idx board
function minecraft:finder/collect/nodes/reset_loop with storage finder:collect loop
