# 每秒刷新所有存活玩家的越界标签
tag @a[team=pillar] remove pillar.border.outside
execute as @a[team=pillar,gamemode=survival] at @s run function minecraft:pillar/border/check_player
