##
## 采蜜大作战：按编号取出单个节点配置并设置蜂蜜等级（宏：idx）
## 由 debug/set_node_honey 调用
##
$data modify storage finder:collect work set from storage finder:collect nodes[$(idx)]
data modify storage finder:collect work.level set from storage finder:collect dbg.level
function minecraft:finder/collect/node/set_level with storage finder:collect work
