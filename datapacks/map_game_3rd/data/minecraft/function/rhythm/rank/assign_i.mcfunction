##
## 节奏回响：若第 idx 个档案为未排名且与最佳成绩相同，则写入当前名次（宏，参数 idx 来自 storage rhythm:temp rank_i）
##
# 跳过不存在或已排名的档案
$execute unless data storage rhythm:state players[$(idx)] run return 0
$execute store result score rhythm.rank.cur_rank board run data get storage rhythm:state players[$(idx)].rank
execute unless score rhythm.rank.cur_rank board matches 0 run return 0

# 读取该档案成绩
$execute store result score rhythm.rank.cur_fin board run data get storage rhythm:state players[$(idx)].finished
$execute store result score rhythm.rank.cur_time board run data get storage rhythm:state players[$(idx)].time
$execute store result score rhythm.rank.cur_reached board run data get storage rhythm:state players[$(idx)].reached

# 判断是否与当前最佳成绩相同（通关看 time、未通关看 reached）
scoreboard players set rhythm.rank.match board 0
execute if score rhythm.rank.best_fin board matches 1 if score rhythm.rank.cur_fin board matches 1 if score rhythm.rank.cur_time board = rhythm.rank.best_time board run scoreboard players set rhythm.rank.match board 1
execute if score rhythm.rank.best_fin board matches 0 if score rhythm.rank.cur_fin board matches 0 if score rhythm.rank.cur_reached board = rhythm.rank.best_reached board run scoreboard players set rhythm.rank.match board 1

# 写入名次、累计并列人数并追加到展示顺序表
execute if score rhythm.rank.match board matches 1 run scoreboard players add rhythm.rank.new board 1
$execute if score rhythm.rank.match board matches 1 store result storage rhythm:state players[$(idx)].rank int 1 run scoreboard players get rhythm.rank.pos board
$execute if score rhythm.rank.match board matches 1 run data modify storage rhythm:temp order append value $(idx)
