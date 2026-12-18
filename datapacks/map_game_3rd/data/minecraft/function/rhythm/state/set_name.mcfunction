##
## 节奏回响：将探测到的玩家名写入档案（宏，参数 idx 来自 storage rhythm:temp capture）
##
$execute if data storage rhythm:state players[$(idx)] run data modify storage rhythm:state players[$(idx)].name set from storage minecraft:team_tmp probe.name
