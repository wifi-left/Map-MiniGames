##
## 方块问答王：为执行者玩家创建档案 marker（执行者为玩家，在 overworld 上下文调用）
## 档案保存名字、总分与名次，供中途离场/掉线后仍参与最终排名
##
execute at @s run function minecraft:team/lib/probe_name
execute in minecraft:overworld run summon minecraft:marker -452 -44 419 {Tags:["quizzer.marker","quizzer.new"],data:{name:"未知玩家"}}
execute if data storage minecraft:team_tmp probe.name run data modify entity @e[tag=quizzer.new,limit=1] data.name set from storage minecraft:team_tmp probe.name
scoreboard players operation @e[tag=quizzer.new,limit=1] quizzer.idx = quizzer.alloc board
scoreboard players operation @s quizzer.idx = quizzer.alloc board
scoreboard players set @e[tag=quizzer.new,limit=1] quizzer.total 0
scoreboard players set @e[tag=quizzer.new,limit=1] quizzer.rank 0
scoreboard players set @s quizzer.total 0
scoreboard players set @s quizzer.ans 0
scoreboard players set @s quizzer.qscore 0
scoreboard players set @s quizzer.rank 0
tag @e[tag=quizzer.new] remove quizzer.new
scoreboard players add quizzer.alloc board 1
