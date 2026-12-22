##
## 掉落：对局进行中/结算中加入者转为旁观
##
gamemode spectator @s
execute in minecraft:overworld run tp @s -367 10 365 0 90
tellraw @s ["§c掉落已经开始，你将以旁观者身份观看，下一场可参加。"]
