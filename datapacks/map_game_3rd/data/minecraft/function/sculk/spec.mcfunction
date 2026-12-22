##
## 幽匿潜行：对局进行中/结算中加入者转为旁观
##
gamemode spectator @s
execute in minecraft:overworld run tp @s -359 -30 259 0 0
tellraw @s ["§c幽匿潜行已经开始或正在结算，你将以旁观者身份观看，下一场可参加。"]
