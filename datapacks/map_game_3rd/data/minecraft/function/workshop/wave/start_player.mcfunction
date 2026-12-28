##
## 工坊大师：波次开始时初始化一名上场玩家（档案 marker、在场标记、展示刷新）
##
# 兜底建档（正常已在 prepare_player 提前建立）；
# archive/activate 会登记 played、移除 pending 并标记在场
execute unless score @s workshop.idx matches 1.. run function workshop/archive/create
function workshop/archive/activate
function workshop/display/refresh_self
