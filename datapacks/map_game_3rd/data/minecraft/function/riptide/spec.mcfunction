##
## 激流回旋：对局进行中/结算中加入者转为旁观
##
gamemode spectator @s
execute in parkourworld run tp @s 641 -46 4 -90 0
tellraw @s ["§c激流回旋已经开始，你将以旁观者身份观看，下一场可参加。"]
