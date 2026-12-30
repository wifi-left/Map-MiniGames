##
## 工坊大师：为执行者玩家创建本场档案 marker（执行者为玩家）
## 在 prepare_player 分配到工坊时即建立（pending），波次正式开始 activate 后才计入排名
## 档案保存名字、积分/完成数、完成用时、工坊槽位与在场状态，用于离线/离场后继续排名与清理工坊
##
execute at @s run function minecraft:team/lib/probe_name
execute in minecraft:overworld run summon minecraft:marker -578 -30 448 {Tags:["workshop.archive","workshop.new","workshop.pending"],data:{name:"未知玩家",roster:[],cells:[0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b],lines:0,lasttime:0,msize:1}}
execute if data storage minecraft:team_tmp probe.name run data modify entity @e[tag=workshop.new,limit=1] data.name set from storage minecraft:team_tmp probe.name
execute if data storage minecraft:team_tmp probe.name run data modify entity @e[tag=workshop.new,limit=1] data.roster append from storage minecraft:team_tmp probe.name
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
