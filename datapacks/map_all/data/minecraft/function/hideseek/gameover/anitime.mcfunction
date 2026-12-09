##
## 躲猫猫：时间结束，全部节点点亮 → 躲藏者获胜
##
title @a[team=hide.play.ani] title {"text":"你赢了！","color":"green","bold":true}
title @a[team=hide.play.hun] title {"text":"你输了！","color":"red","bold":true}
tellraw @a [{"text":"\n[躲猫猫] ",color:"gold"},{"text":"时间结束，全部节点已点亮，躲藏者获胜！\n",color:"green"}]
scoreboard players set hide.winner board 1
function hideseek/gameover/settle_all
function hideseek/gameover/over
