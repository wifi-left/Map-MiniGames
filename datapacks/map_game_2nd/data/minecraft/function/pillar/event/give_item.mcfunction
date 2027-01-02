# 事件③：额外物品（所有存活玩家立刻获得 2 个随机物品）
title @a[team=pillar] subtitle ["\u00a7f额外物品"]
tellraw @a[team=pillar] ["\u00a76[随机事件] \u00a7a额外物品！\u00a7f所有存活玩家获得 2 个随机物品。"]
execute as @a[team=pillar] at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 1.2 1
execute as @a[team=pillar,gamemode=survival] at @s run loot give @s loot lucky_pillar/demo
execute as @a[team=pillar,gamemode=survival] at @s run loot give @s loot lucky_pillar/demo
