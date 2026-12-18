##
## 节奏回响：选出当前未排名档案中的最佳成绩组，写入同一名次并继续下一组
##
execute if score rhythm.rank.left board matches ..0 run return 0

# 初始化最佳候选（通关优先、time 最小；未通关按 reached 最大）
scoreboard players set rhythm.rank.has_best board 0
scoreboard players set rhythm.rank.best_fin board 0
scoreboard players set rhythm.rank.best_time board 2147483647
scoreboard players set rhythm.rank.best_reached board -1

# 扫描所有未排名档案，选出最佳成绩组
scoreboard players set rhythm.rank.i board 0
function minecraft:rhythm/rank/scan_loop
execute unless score rhythm.rank.has_best board matches 1 run return 0

# 为与最佳成绩相同的全部档案写入当前名次，并追加到展示顺序表
scoreboard players set rhythm.rank.new board 0
scoreboard players set rhythm.rank.i board 0
function minecraft:rhythm/rank/assign_loop

# 名次顺延“并列人数”，剩余未排名者继续下一组
execute if score rhythm.rank.new board matches 1.. run scoreboard players operation rhythm.rank.pos board += rhythm.rank.new board
execute if score rhythm.rank.new board matches 1.. run scoreboard players operation rhythm.rank.left board -= rhythm.rank.new board
execute if score rhythm.rank.new board matches 0 run scoreboard players set rhythm.rank.left board 0
execute if score rhythm.rank.left board matches 1.. run function minecraft:rhythm/rank/step
