
##
## 方块扫雷：为执行者玩家创建档案 marker（执行者为玩家，在 overworld 上下文调用）
## 档案保存名字、累计得分、总用时、剩余回合数与轮转顺序。
##
execute at @s run function minecraft:team/lib/probe_name
execute in minecraft:overworld run summon minecraft:marker -452 -44 288 {Tags:["sweeper.player","sweeper.new"],data:{name:"未知玩家"}}
execute in minecraft:overworld if data storage minecraft:team_tmp probe.name run data modify entity @e[tag=sweeper.new,limit=1] data.name set from storage minecraft:team_tmp probe.name
scoreboard players operation @e[tag=sweeper.new,limit=1] sweeper.idx = sweeper.alloc board
scoreboard players operation @s sweeper.idx = sweeper.alloc board
scoreboard players set @e[tag=sweeper.new,limit=1] sweeper.total 0
scoreboard players set @e[tag=sweeper.new,limit=1] sweeper.time 0
scoreboard players set @e[tag=sweeper.new,limit=1] sweeper.rank 0
scoreboard players operation @e[tag=sweeper.new,limit=1] sweeper.left = sweeper.rounds board
tag @e[tag=sweeper.new] remove sweeper.new
scoreboard players add sweeper.alloc board 1
