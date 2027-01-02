##
## 方块问答王：本题结算（公布正确答案、解析、各人得分并播放结算动画）
##
execute if score quizzer.state state matches 4 run return 0
scoreboard players set quizzer.state state 4
scoreboard players operation quizzer.time board = quizzer.cfg.settle board
function minecraft:quizzer/hud_time
function minecraft:quizzer/item/clear_all

# 统计本题已作答人数
scoreboard players set quizzer.resp.done board 0
execute as @a[team=quizzer,scores={quizzer.idx=0..},tag=quizzer.answered] run scoreboard players add quizzer.resp.done board 1
scoreboard players set quizzer.resp.active board 0
execute as @a[team=quizzer,scores={quizzer.idx=0..}] run scoreboard players add quizzer.resp.active board 1

# 展示区高亮正确答案并显示简短解析
function minecraft:quizzer/display/reveal

# 聊天栏输出完整答案、解析与依据
tellraw @a[team=quizzer] [{"text":"\n§6§l════ 第 ","color":"gold"},{"score":{"name":"quizzer.qno","objective":"board"},"color":"yellow"},{"text":" 题结算 ════\n","color":"gold"},{"text":"§a正确答案：§l","color":"green"},{"nbt":"ans_letter","storage":"quizzer:cur","color":"green","bold":true,"interpret":true},{"text":" ","color":"green"},{"nbt":"ans_opt","storage":"quizzer:cur","color":"green","interpret":true},{"text":"\n§7解析：","color":"gray"},{"nbt":"data.expl","storage":"quizzer:cur","color":"white","interpret":true},{"text":"\n§8依据：","color":"dark_gray"},{"nbt":"data.src","storage":"quizzer:cur","color":"dark_gray","interpret":true},{"text":"\n"}]

title @a[team=quizzer] title {text:"正确答案公布",color:"green"}
title @a[team=quizzer] subtitle {text:"请看展示区与聊天栏",color:"yellow"}
execute as @a[team=quizzer,scores={quizzer.idx=0..}] run function minecraft:quizzer/round/reveal_player
playsound minecraft:block.note_block.bell player @a[team=quizzer] -451.5 -59.5 433.5 1 1 1
