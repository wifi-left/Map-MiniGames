##
## 采蜜大作战：全节点初始化循环（宏：idx）
## 按节点类型设置开局蜂蜜等级：安全蜂箱固定 5（采后不补充）；带营火蜂巢随机 1..5；危险蜂巢随机 3..5
##
execute if score finder.n.init.idx board matches 31.. run return 0
$data modify storage finder:collect work set from storage finder:collect nodes[$(idx)]
execute store result storage finder:collect work.level int 1 run random value 1..5
execute if data storage finder:collect work{k:0} run data modify storage finder:collect work.level set value 5
execute if data storage finder:collect work{k:2} run execute store result storage finder:collect work.level int 1 run random value 3..5
function minecraft:finder/collect/node/init with storage finder:collect work
scoreboard players add finder.n.init.idx board 1
execute store result storage finder:collect loop.idx int 1 run scoreboard players get finder.n.init.idx board
function minecraft:finder/collect/nodes/init_loop with storage finder:collect loop
