# 当前玩家击出/超时后转入旁观，等待球停稳
clear @s
gamemode spectator @s
execute in overworld run tp @s 683 -50 -186 0 90
playsound entity.player.teleport player @s ~ ~ ~ 1 0 1
