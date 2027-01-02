# 事件⑪：生命恢复（所有存活玩家立刻恢复少量生命并获得 10 秒再生 I）
title @a[team=pillar] subtitle ["\u00a7f生命恢复"]
tellraw @a[team=pillar] ["\u00a76[随机事件] \u00a7a生命恢复！\u00a7f所有存活玩家恢复生命并获得 10 秒再生 I。"]
execute as @a[team=pillar] at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1.2 1

execute as @a[team=pillar,gamemode=survival] run effect give @s minecraft:instant_health 1 0 true
execute as @a[team=pillar,gamemode=survival] run effect give @s minecraft:regeneration 10 0 true
