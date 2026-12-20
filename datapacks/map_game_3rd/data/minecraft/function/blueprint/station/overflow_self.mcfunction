##
## 蓝图筑造：清理执行者玩家所在建造台外侧越界放置的混凝土（执行者为玩家）
##
execute unless score @s blueprint.slot matches 0..15 run return 0
function blueprint/station/coords
execute in minecraft:overworld run function blueprint/station/clear_overflow with storage blueprint:tmp st
