##
## 方块问答王：图标出现时文本组整体上移 1 格
##
execute in minecraft:overworld as @e[tag=quizzer.disp.text] at @s run tp @s ~ ~1 ~
scoreboard players set quizzer.disp.shifted board 1
