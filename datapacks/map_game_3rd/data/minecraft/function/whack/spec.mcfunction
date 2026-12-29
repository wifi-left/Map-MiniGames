##
## 打地鼠：对局进行中/结算中加入者转为旁观
##
gamemode spectator @s
execute in minecraft:overworld run tp @s -452 -61 191 0 0
tellraw @s ["§c打地鼠已经开始，你将以旁观者身份观看，下一场可参加。"]
