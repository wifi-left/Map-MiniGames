##
## 采蜜大作战：模拟蜜蜂采蜜循环下一步（宏：idx）
##
scoreboard players add finder.n.step.idx board 1
execute store result storage finder:collect loop.idx int 1 run scoreboard players get finder.n.step.idx board
function minecraft:finder/collect/nodes/step_loop with storage finder:collect loop
