##
## 方块问答王：清理展示区实体
##
execute in minecraft:overworld run kill @e[tag=quizzer.display]
scoreboard players set quizzer.disp.shifted board 0
