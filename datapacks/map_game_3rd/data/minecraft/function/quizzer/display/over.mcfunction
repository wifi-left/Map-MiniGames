##
## 方块问答王：最终排名展示时的展示区内容
##
execute if score quizzer.disp.shifted board matches 1 run function minecraft:quizzer/display/shift_down
execute in minecraft:overworld run data modify entity @e[tag=quizzer.disp.main,limit=1] text set value "§6§l最终结算\n§6§l最终排名已公布\n§7请查看聊天栏中的前 5 名与自己的名次/总分\n§e将在 5 秒后返回等候大厅"
execute in minecraft:overworld run data modify entity @e[tag=quizzer.disp.icon,limit=1] item.id set value "minecraft:stone"
execute in minecraft:overworld run data modify entity @e[tag=quizzer.disp.icon,limit=1] transformation.scale set value [0f,0f,0f]
