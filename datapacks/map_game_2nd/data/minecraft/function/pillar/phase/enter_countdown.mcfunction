# 缩圈全部完成：固定顶界 y=-58，进入约 60 秒结束倒计时
scoreboard players set pillar.phase board 5
scoreboard players set pillar.vert.h100 board -5800
scoreboard players set pillar.vert.display board -58
execute store result storage minecraft:temp pillar_border.h double 0.01 run scoreboard players get pillar.vert.h100 board

title @a[team=pillar] title ["\u00a7a缩圈结束！"]
title @a[team=pillar] subtitle ["\u00a7e进入最后 60 秒结束倒计时"]
tellraw @a[team=pillar] ["\u00a7a缩圈已结束！\u00a7e距离游戏结束还有 \u00a7c60s\u00a7e。"]
execute as @a[team=pillar] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1.5 1
