##
## 采蜜大作战：全节点恢复空巢（蜂蜜等级 0，并重置 4~20 秒计时）
##
scoreboard players set finder.n.reset.idx board 0
execute store result storage finder:collect loop.idx int 1 run scoreboard players get finder.n.reset.idx board
function minecraft:finder/collect/nodes/reset_loop with storage finder:collect loop
