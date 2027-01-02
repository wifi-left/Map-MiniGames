##
## 宝石大劫案：准备阶段提示（执行者=玩家）
##
title @s title {bold:true,color:"aqua",text:"宝石大劫案"}
title @s subtitle {text:"10 秒后开始",color:"yellow"}
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
