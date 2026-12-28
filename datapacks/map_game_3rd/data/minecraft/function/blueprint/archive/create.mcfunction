##
## 蓝图筑造：为执行者玩家创建本场档案 marker（执行者为玩家）
## 在 prepare_player 分配到建造台时即建立（pending），波次正式开始 activate 后才计入排名
## 档案保存名字、完成数、完成用时、建造台槽位与在场状态，用于离线/离场后继续排名与清理建造台
##
execute at @s run function minecraft:team/lib/probe_name
execute in minecraft:overworld run summon minecraft:marker -627 -30 344 {Tags:["blueprint.archive","blueprint.new","blueprint.pending"],data:{name:"未知玩家"}}
execute if data storage minecraft:team_tmp probe.name run data modify entity @e[tag=blueprint.new,limit=1] data.name set from storage minecraft:team_tmp probe.name
scoreboard players operation @e[tag=blueprint.new,limit=1] blueprint.idx = blueprint.alloc board
scoreboard players operation @s blueprint.idx = blueprint.alloc board
scoreboard players set @e[tag=blueprint.new,limit=1] blueprint.done 0
scoreboard players set @e[tag=blueprint.new,limit=1] blueprint.time 0
scoreboard players set @e[tag=blueprint.new,limit=1] blueprint.rank 0
scoreboard players set @e[tag=blueprint.new,limit=1] blueprint.active 1
scoreboard players operation @e[tag=blueprint.new,limit=1] blueprint.slot = @s blueprint.slot
tag @e[tag=blueprint.new] remove blueprint.new
scoreboard players add blueprint.alloc board 1
