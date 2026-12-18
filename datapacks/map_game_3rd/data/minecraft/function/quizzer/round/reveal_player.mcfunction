##
## 方块问答王：向每位参与者反馈本题正误与得分（执行者为玩家）
##
execute if entity @s[tag=quizzer.answered] if score @s quizzer.qscore matches 1.. run title @s actionbar [{"text":"答对了！+","color":"green"},{"score":{"name":"@s","objective":"quizzer.qscore"},"color":"gold"},{"text":" 分 | 总分 ","color":"gray"},{"score":{"name":"@s","objective":"quizzer.total"},"color":"yellow"}]
execute if entity @s[tag=quizzer.answered] if score @s quizzer.qscore matches 1.. run tellraw @a[team=quizzer] [{"selector":"@s","color":"yellow"}," §a答对了！§6+",{"score":{"name":"@s","objective":"quizzer.qscore"},"color":"gold"}," §7分 · 总分 §e",{"score":{"name":"@s","objective":"quizzer.total"},"color":"yellow"}]
execute if entity @s[tag=quizzer.answered] if score @s quizzer.qscore matches 1.. at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1 1

execute if entity @s[tag=quizzer.answered] if score @s quizzer.qscore matches 0 run title @s actionbar [{"text":"答错了 | 总分 ","color":"red"},{"score":{"name":"@s","objective":"quizzer.total"},"color":"yellow"}]
execute if entity @s[tag=quizzer.answered] if score @s quizzer.qscore matches 0 run tellraw @a[team=quizzer] [{"selector":"@s","color":"yellow"}," §c答错了。§7总分 §e",{"score":{"name":"@s","objective":"quizzer.total"},"color":"yellow"}]
execute if entity @s[tag=quizzer.answered] if score @s quizzer.qscore matches 0 at @s run playsound entity.villager.no player @s ~ ~ ~ 1 0.9 1

execute unless entity @s[tag=quizzer.answered] run title @s actionbar [{"text":"未作答/超时 | 总分 ","color":"gray"},{"score":{"name":"@s","objective":"quizzer.total"},"color":"yellow"}]
execute unless entity @s[tag=quizzer.answered] run tellraw @a[team=quizzer] [{"selector":"@s","color":"yellow"}," §7未作答/超时。总分 §e",{"score":{"name":"@s","objective":"quizzer.total"},"color":"yellow"}]
execute unless entity @s[tag=quizzer.answered] at @s run playsound block.anvil.land player @s ~ ~ ~ 1 0.8 1
