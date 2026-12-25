##
## 采蜜大作战：模拟蜜蜂采蜜循环（宏：idx）
## 安全蜂箱（k:0）不补充蜂蜜；带营火蜂巢（k:1）与危险蜂巢（k:2）按 1~5 秒/级补到 5
##
execute if score finder.n.step.idx board matches 31.. run return 0
$data modify storage finder:collect work set from storage finder:collect nodes[$(idx)]
execute unless data storage finder:collect work{k:0} run function minecraft:finder/collect/node/step with storage finder:collect work
function minecraft:finder/collect/nodes/step_next with storage finder:collect loop
