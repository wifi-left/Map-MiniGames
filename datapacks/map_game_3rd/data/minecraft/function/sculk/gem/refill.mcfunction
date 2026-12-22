##
## 幽匿潜行：每 15 秒为时空的活跃宝石点补充 1 颗（每点最多 1 颗）
##
execute as @e[tag=sculk.gem.point,tag=sculk.gem.active] at @s unless entity @e[type=item,tag=sculk.gem.spawned,distance=..2] run function minecraft:sculk/gem/summon_here
