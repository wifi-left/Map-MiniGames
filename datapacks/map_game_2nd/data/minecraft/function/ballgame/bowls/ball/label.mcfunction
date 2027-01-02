# 宏：把悬浮名牌设置为对应编号玩家的名字
$data modify entity @s text set value {selector:"@a[team=ballgame,scores={bowl.pid=$(pid)}]"}
