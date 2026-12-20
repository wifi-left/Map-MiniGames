##
## 工坊大师：用同步缓存更新档案 marker（执行者为档案 marker）
##
scoreboard players operation @s workshop.done = workshop.sync.done board
scoreboard players operation @s workshop.score = workshop.sync.score board
scoreboard players operation @s workshop.time = workshop.sync.time board
