##
## 洞洞墙：对局进行中/结算中加入者转为旁观
##
gamemode spectator @s
execute in minecraft:overworld run tp @s -726 -53 279 180 0
tellraw @s ["§c洞洞墙已经开始，你将以旁观者身份观看，下一场可参加。"]
