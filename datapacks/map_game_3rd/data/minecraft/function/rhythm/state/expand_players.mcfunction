##
## 节奏回响：把玩家档案列表预先扩展到本场人数（避免按下标写入越界）
##
execute if score rhythm.alloc board >= rhythm.pcount board run return 0
data modify storage rhythm:state players append value {name:"",idx:0,reached:1,finished:0b,time:0,rank:0}
execute store result storage rhythm:state players[-1].idx int 1 run scoreboard players get rhythm.alloc board
scoreboard players add rhythm.alloc board 1
return run function minecraft:rhythm/state/expand_players
