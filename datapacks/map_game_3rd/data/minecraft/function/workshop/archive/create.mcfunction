##
## 工坊大师：为执行者玩家创建本场档案 marker（执行者为玩家）
## 档案保存名字、完成数、完成用时、工坊槽位与在场状态，用于离线/离场后继续排名
##
execute at @s run function minecraft:team/lib/probe_name
execute in minecraft:overworld run summon minecraft:marker -578 -30 448 {Tags:["workshop.archive","workshop.new"],data:{name:"未知玩家"}}
execute if data storage minecraft:team_tmp probe.name run data modify entity @e[tag=workshop.new,limit=1] data.name set from storage minecraft:team_tmp probe.name
scoreboard players operation @e[tag=workshop.new,limit=1] workshop.idx = workshop.alloc board
scoreboard players operation @s workshop.idx = workshop.alloc board
scoreboard players set @e[tag=workshop.new,limit=1] workshop.done 0
scoreboard players set @e[tag=workshop.new,limit=1] workshop.score 0
scoreboard players set @e[tag=workshop.new,limit=1] workshop.time 0
scoreboard players set @e[tag=workshop.new,limit=1] workshop.rank 0
scoreboard players set @e[tag=workshop.new,limit=1] workshop.active 1
scoreboard players operation @e[tag=workshop.new,limit=1] workshop.slot = @s workshop.slot
tag @e[tag=workshop.new] remove workshop.new
scoreboard players add workshop.alloc board 1
tag @s add workshop.played
