##
## 躲猫猫：时间结束，节点未全亮 → 猎人获胜
##
title @a[team=hide.play.hun] title {"text":"你赢了！","color":"green","bold":true}
title @a[team=hide.play.ani] title {"text":"你输了！","color":"red","bold":true}
tellraw @a [{"text":"\n[躲猫猫] ",color:"gold"},{"text":"时间结束，躲藏者未能守住全部节点，猎人获胜！\n",color:"red"}]
scoreboard players set hide.winner board 2
function hideseek/gameover/settle_all
function hideseek/gameover/over
