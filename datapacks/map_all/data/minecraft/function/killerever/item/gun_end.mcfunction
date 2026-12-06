##
## 密室杀手：手枪弹道结束（命中或走满 32 格）
##
particle minecraft:end_rod ~ ~ ~ 0.05 0.05 0.05 0.01 3 normal @a
kill @e[tag=killer.gun.point]
tag @a remove killer.gun.hit
