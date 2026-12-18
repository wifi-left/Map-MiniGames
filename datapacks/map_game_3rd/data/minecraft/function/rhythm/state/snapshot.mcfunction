##
## 节奏回响：写入玩家档案成绩（宏，参数 idx 来自 storage rhythm:temp snapshot）
##
$execute unless data storage rhythm:state players[$(idx)] run return 0
$execute store result storage rhythm:state players[$(idx)].reached int 1 run scoreboard players get @s rhythm.reached
$execute store result storage rhythm:state players[$(idx)].time int 1 run scoreboard players get @s rhythm.finish
$execute store success storage rhythm:state players[$(idx)].finished byte 1 run execute if entity @s[tag=rhythm.finished]
