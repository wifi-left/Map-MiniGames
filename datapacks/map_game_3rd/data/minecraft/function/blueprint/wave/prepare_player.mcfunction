##
## 蓝图筑造：把执行者放入其建造台（清物品/效果、冒险模式、传送、清空并加载样板）
##
tag @s add blueprint.session
tag @s add blueprint.wave
tag @s remove blueprint.queued
scoreboard players reset @s blueprint.q
scoreboard players reset @s blueprint.idx
scoreboard players set @s blueprint.done 0
scoreboard players set @s blueprint.time 0
scoreboard players set @s blueprint.sample 0
# 提前建立档案 marker（pending）：离场/掉线时据此定位建造台并清理
execute unless score @s blueprint.idx matches 1.. run function blueprint/archive/create
clear @s
effect clear @s
gamemode adventure @s
function blueprint/station/attach
