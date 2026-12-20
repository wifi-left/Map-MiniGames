##
## 蓝图筑造：用同步缓存更新档案 marker（执行者为档案 marker）
##
scoreboard players operation @s blueprint.done = blueprint.sync.done board
scoreboard players operation @s blueprint.time = blueprint.sync.time board
