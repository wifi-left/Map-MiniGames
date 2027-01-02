##
## 方块问答王：按总分计算竞争名次（并列同名次，1,2,2,4），展示前 5 名与自己的成绩
##
execute as @e[tag=quizzer.marker] run scoreboard players set @s quizzer.rank 0
execute as @e[tag=quizzer.marker] run function minecraft:quizzer/rank/one

tellraw @a[team=quizzer] ["\n§6§l════ 最终排名（前 5 名） ════"]
scoreboard players set quizzer.rank.pos board 1
function minecraft:quizzer/rank/show
tellraw @a[team=quizzer] ["§7（仅展示前 5 名；你的名次与总分见下方）"]
execute as @a[team=quizzer,scores={quizzer.idx=0..}] run function minecraft:quizzer/state/read_rank_self
execute as @a[team=quizzer,scores={quizzer.idx=0..}] run function minecraft:quizzer/rank/self_msg
