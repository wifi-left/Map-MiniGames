# 蹴鞠：y >= -45 的出界球返回中心自由球点（执行者=箭矢）
kill @e[type=marker,tag=cuju.arrow.trail]
tag @a[team=ballgame] remove cuju.shooter
tag @a[team=ballgame] remove cuju.holder
execute in overworld positioned 985 -54 -173 run function minecraft:ballgame/cuju/ball/spawn
tellraw @a[team=ballgame] ["§c箭矢飞得过高出界，§e自由球已重置回中心！"]
title @a[team=ballgame] actionbar ["§c箭矢出界，§e自由球已回到中心"]
execute as @a[team=ballgame] at @s run playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1 1
kill @s