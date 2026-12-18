##
## 节奏回响：为执行者玩家分配唯一档案下标并写入档案与玩家名（执行者为玩家）
##
tag @s add rhythm.ordered
scoreboard players operation @s rhythm.idx = rhythm.alloc board
scoreboard players add rhythm.alloc board 1
execute unless score @s rhythm.idx matches 0.. run return 0
data modify storage rhythm:temp entry set value {idx:0}
execute store result storage rhythm:temp entry.idx int 1 run scoreboard players get @s rhythm.idx
function minecraft:rhythm/state/init_player with storage rhythm:temp entry
# init_player 会重置档案，名字在写入档案之后再抓取写入
function minecraft:rhythm/state/capture_name
