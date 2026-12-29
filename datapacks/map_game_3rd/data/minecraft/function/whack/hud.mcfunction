##
## 打地鼠：对局中每名玩家的动作栏 HUD（执行者 = 玩家）
## 显示：剩余时间 / 个人分数
##
title @s actionbar [{"text":"剩余 ","color":"yellow"},{"score":{"name":"whack.time","objective":"board"},"color":"red"},{"text":"s  |  ","color":"gray"},{"text":"我的分数 ","color":"yellow"},{"score":{"name":"@s","objective":"number"},"color":"aqua"}]
