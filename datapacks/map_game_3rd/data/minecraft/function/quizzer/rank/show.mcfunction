##
## 方块问答王：按名次 1..5 输出前 5 名（并列同名的档案一起输出）
##
execute if score quizzer.rank.pos board matches 6.. run return 0
execute as @e[tag=quizzer.marker] if score @s quizzer.rank = quizzer.rank.pos board run tellraw @a[team=quizzer] [{"text":"§6§l第 ","color":"gold"},{"score":{"name":"@s","objective":"quizzer.rank"},"color":"yellow"},{"text":" 名 ","color":"gold"},{"nbt":"data.name","entity":"@s","color":"yellow","interpret":true},{"text":" §7总分 §6"},{"score":{"name":"@s","objective":"quizzer.total"},"color":"gold"}]
scoreboard players add quizzer.rank.pos board 1
function minecraft:quizzer/rank/show
