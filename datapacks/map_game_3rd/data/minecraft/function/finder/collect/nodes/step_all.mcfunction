##
## 采蜜大作战：模拟蜜蜂采蜜——每秒检查全部节点（安全蜂箱不补充）
##
scoreboard players set finder.n.step.idx board 0
execute store result storage finder:collect loop.idx int 1 run scoreboard players get finder.n.step.idx board
function minecraft:finder/collect/nodes/step_loop with storage finder:collect loop
