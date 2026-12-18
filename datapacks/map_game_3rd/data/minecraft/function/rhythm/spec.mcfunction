##
## 节奏回响：对局进行中再加入者转为旁观
##
gamemode spectator @s
execute in minecraft:overworld run tp @s -452 -60 340 0 0
tellraw @s ["§c节奏回响已经开始，你将以旁观者身份观看本场，下一场可参加。"]
