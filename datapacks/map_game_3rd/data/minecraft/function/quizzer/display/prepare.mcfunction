##
## 方块问答王：准备阶段展示内容
##
execute if score quizzer.disp.shifted board matches 1 run function minecraft:quizzer/display/shift_down
execute in minecraft:overworld run data modify entity @e[tag=quizzer.disp.main,limit=1] text set value "§e准备开始……\n§6§l方块问答王§r\n§f每题 15 秒：右键快捷栏第 2/4/6/8 格的四件彩色回答物品提交 A/B/C/D\n§7答对按剩余时间得 1~5 分，答错或超时 0 分\n§7全部答完后公布正确答案，全部题目结束按总分排名"
execute in minecraft:overworld run data modify entity @e[tag=quizzer.disp.icon,limit=1] item.id set value "minecraft:stone"
execute in minecraft:overworld run data modify entity @e[tag=quizzer.disp.icon,limit=1] transformation.scale set value [0f,0f,0f]
