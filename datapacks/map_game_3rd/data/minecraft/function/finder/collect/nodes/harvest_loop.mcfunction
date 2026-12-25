##
## 采蜜大作战：附近被采集节点扫描循环（宏：idx）
##
execute if score finder.n.harv.idx board matches 31.. run return 0
$data modify storage finder:collect work set from storage finder:collect nodes[$(idx)]
function minecraft:finder/collect/nodes/harvest_one with storage finder:collect work
scoreboard players add finder.n.harv.idx board 1
execute store result storage finder:collect scan.idx int 1 run scoreboard players get finder.n.harv.idx board
function minecraft:finder/collect/nodes/harvest_loop with storage finder:collect scan
