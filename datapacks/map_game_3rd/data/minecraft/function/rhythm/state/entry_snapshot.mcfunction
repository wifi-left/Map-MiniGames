##
## 节奏回响：刷新执行者玩家当前成绩到档案（执行者为玩家）
##
execute unless score @s rhythm.idx matches 0.. run return 0
data modify storage rhythm:temp snapshot set value {idx:0}
execute store result storage rhythm:temp snapshot.idx int 1 run scoreboard players get @s rhythm.idx
function minecraft:rhythm/state/snapshot with storage rhythm:temp snapshot
