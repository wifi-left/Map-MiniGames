##
## 采蜜大作战：全节点初始化（开局随机蜂蜜等级 1..5，并重置 4~20 秒计时）
##
scoreboard players set finder.n.init.idx board 0
execute store result storage finder:collect loop.idx int 1 run scoreboard players get finder.n.init.idx board
function minecraft:finder/collect/nodes/init_loop with storage finder:collect loop
