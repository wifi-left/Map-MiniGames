##
## 躲猫猫：所有动物都被转化 → 猎人获胜
##
title @a[team=hide.play.hun] title {"text":"你赢了！","color":"green","bold":true}
title @a[team=hide.play.ani] title {"text":"你输了！","color":"red","bold":true}
tellraw @a [{"text":"\n[躲猫猫] ",color:"gold"},{"text":"所有躲避者被转化，猎人获胜！\n",color:"red"}]
scoreboard players set hide.winner board 2
function hideseek/gameover/settle_all
function hideseek/gameover/over
