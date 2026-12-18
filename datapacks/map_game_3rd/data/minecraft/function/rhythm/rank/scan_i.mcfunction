##
## 节奏回响：读取第 idx 个档案成绩并更新最佳候选（宏，参数 idx 来自 storage rhythm:temp rank_i）
##
# 跳过不存在或已排名的档案
$execute unless data storage rhythm:state players[$(idx)] run return 0
$execute store result score rhythm.rank.cur_rank board run data get storage rhythm:state players[$(idx)].rank
execute unless score rhythm.rank.cur_rank board matches 0 run return 0

# 读取该档案成绩
$execute store result score rhythm.rank.cur_fin board run data get storage rhythm:state players[$(idx)].finished
$execute store result score rhythm.rank.cur_time board run data get storage rhythm:state players[$(idx)].time
$execute store result score rhythm.rank.cur_reached board run data get storage rhythm:state players[$(idx)].reached

# 判断当前档案是否严格优于当前最佳候选
scoreboard players set rhythm.rank.take board 0
execute if score rhythm.rank.has_best board matches 0 run scoreboard players set rhythm.rank.take board 1
execute if score rhythm.rank.has_best board matches 1 if score rhythm.rank.cur_fin board matches 1 if score rhythm.rank.best_fin board matches 0 run scoreboard players set rhythm.rank.take board 1
execute if score rhythm.rank.has_best board matches 1 if score rhythm.rank.cur_fin board matches 1 if score rhythm.rank.best_fin board matches 1 if score rhythm.rank.cur_time board < rhythm.rank.best_time board run scoreboard players set rhythm.rank.take board 1
execute if score rhythm.rank.has_best board matches 1 if score rhythm.rank.cur_fin board matches 0 if score rhythm.rank.best_fin board matches 0 if score rhythm.rank.cur_reached board > rhythm.rank.best_reached board run scoreboard players set rhythm.rank.take board 1

# 采纳新最佳候选
execute if score rhythm.rank.take board matches 1 run scoreboard players set rhythm.rank.has_best board 1
execute if score rhythm.rank.take board matches 1 run scoreboard players operation rhythm.rank.best_fin board = rhythm.rank.cur_fin board
execute if score rhythm.rank.take board matches 1 run scoreboard players operation rhythm.rank.best_time board = rhythm.rank.cur_time board
execute if score rhythm.rank.take board matches 1 run scoreboard players operation rhythm.rank.best_reached board = rhythm.rank.cur_reached board
