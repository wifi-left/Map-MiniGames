##
## 节奏回响：抓取执行者玩家名并写入其档案（执行者为玩家）
## 使用 team/lib/probe_name 探测（结果在 storage minecraft:team_tmp probe.name）
## 探测失败时保留空名，结算展示兜底为“未知玩家”
##
execute unless score @s rhythm.idx matches 0.. run return 0
execute at @s run function minecraft:team/lib/probe_name
execute unless data storage minecraft:team_tmp probe.name run return 0
data modify storage rhythm:temp capture set value {idx:0}
execute store result storage rhythm:temp capture.idx int 1 run scoreboard players get @s rhythm.idx
function minecraft:rhythm/state/set_name with storage rhythm:temp capture
