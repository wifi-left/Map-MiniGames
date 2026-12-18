##
## 方块问答王：图标消失时文本组下移 1 格恢复基准位置
##
execute in minecraft:overworld as @e[tag=quizzer.disp.text] at @s run tp @s ~ ~-1 ~
scoreboard players set quizzer.disp.shifted board 0
