##
## 蓝图筑造：把指定样板结构放置到当前建造台参考区最小角（宏）
## 参数：id（样板结构 id，不含 minecraft:blueprint/ 前缀）、rx、rz
##
$place template minecraft:blueprint/$(id) $(rx) -52 $(rz)
