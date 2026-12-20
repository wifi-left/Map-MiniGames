##
## 工坊大师：波次开始时初始化一名上场玩家（档案 marker、在场标记、展示刷新）
##
execute unless score @s workshop.idx matches 1.. run function workshop/archive/create
function workshop/archive/activate
function workshop/display/refresh_self
