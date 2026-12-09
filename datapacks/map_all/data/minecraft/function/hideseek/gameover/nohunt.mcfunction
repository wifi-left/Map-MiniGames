##
## 躲猫猫：猎人全部离线（中途退出）→ 躲藏者获胜
##
title @a[team=hide.play.ani] title {"text":"你赢了！","color":"green","bold":true}
tellraw @a [{"text":"\n[躲猫猫] ",color:"gold"},{"text":"猎人已全部离开，躲藏者获胜！\n",color:"green"}]
scoreboard players set hide.winner board 1
function hideseek/gameover/settle_all
function hideseek/gameover/over
