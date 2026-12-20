##
## 蓝图筑造：清空执行者（玩家或带 blueprint.slot 的档案 marker）对应建造台的建筑区与参考区
##
function blueprint/station/coords
execute in minecraft:overworld run function blueprint/station/clear_both with storage blueprint:tmp st
execute in minecraft:overworld run function blueprint/station/clear_overflow with storage blueprint:tmp st
