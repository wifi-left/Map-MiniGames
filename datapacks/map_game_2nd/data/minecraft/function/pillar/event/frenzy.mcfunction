# 事件⑩：狂热时刻（所有存活玩家获得速度 I 与跳跃提升 I 15 秒）
title @a[team=pillar] subtitle ["\u00a7f狂热时刻"]
tellraw @a[team=pillar] ["\u00a76[随机事件] \u00a7b狂热时刻！\u00a7f所有存活玩家获得速度 I 与跳跃提升 I 15 秒。"]
execute as @a[team=pillar] at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1.4 1

execute as @a[team=pillar,gamemode=survival] run effect give @s minecraft:speed 15 0 true
execute as @a[team=pillar,gamemode=survival] run effect give @s minecraft:jump_boost 15 0 true
