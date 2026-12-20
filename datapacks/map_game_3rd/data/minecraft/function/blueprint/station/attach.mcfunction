##
## 蓝图筑造：把执行者放入其 blueprint.slot 对应建造台：传送到站位中心并加载随机样板
##
function blueprint/station/coords
execute in minecraft:overworld run function blueprint/station/tp with storage blueprint:tmp st
function blueprint/station/load_sample
