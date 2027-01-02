# 事件④：随机药水效果（所有存活玩家随机获得 10~20 秒等级 1 效果）
title @a[team=pillar] subtitle ["\u00a7f随机药水效果"]
tellraw @a[team=pillar] ["\u00a76[随机事件] \u00a7d随机药水效果！\u00a7f所有存活玩家获得随机效果。"]
execute as @a[team=pillar] at @s run playsound minecraft:entity.witch.drink master @s ~ ~ ~ 1 1 1
execute as @a[team=pillar,gamemode=survival] at @s run function minecraft:pillar/event/potion/apply
