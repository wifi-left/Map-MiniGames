##
## 工坊大师：为执行者玩家读取名字并追加到其队伍 marker 的 data.roster（去重同名）
##
execute at @s run function minecraft:team/lib/probe_name
scoreboard players operation workshop.dc.pidx board = @s workshop.idx
execute in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.dc.pidx board run function workshop/group/do_append_name
