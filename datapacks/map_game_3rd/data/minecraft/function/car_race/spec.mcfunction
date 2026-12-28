##
## 赛车：对局进行中/结算中加入者转为旁观
##
gamemode spectator @s
execute in parkourworld run tp @s 642.0 -58 -108.0 -180 0
tellraw @s ["§c赛车已经开始，你将以旁观者身份观看，下一场可参加。"]
