# 物品入口开火：先标记参数来源为物品，再走物品与函数 API 共用的行为档分派
data modify storage gun:shot source set value "item"
function gun:fire/dispatch
return 1
