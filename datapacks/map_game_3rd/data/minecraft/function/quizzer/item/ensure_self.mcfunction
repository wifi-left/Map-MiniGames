##
## 方块问答王：确保未作答玩家快捷栏第 2/4/6/8 格拥有四件回答物品
## 若任一槽位缺失（例如按 Q 丢弃），清除残余回答物品并重新发放四件
##
execute if entity @s[tag=quizzer.answered] run return 0
execute unless score quizzer.state state matches 3 run return 0
execute unless items entity @s hotbar.1 *[custom_data~{quizzer_ans:1}] run function minecraft:quizzer/item/restore_self
execute unless items entity @s hotbar.3 *[custom_data~{quizzer_ans:2}] run function minecraft:quizzer/item/restore_self
execute unless items entity @s hotbar.5 *[custom_data~{quizzer_ans:3}] run function minecraft:quizzer/item/restore_self
execute unless items entity @s hotbar.7 *[custom_data~{quizzer_ans:4}] run function minecraft:quizzer/item/restore_self
