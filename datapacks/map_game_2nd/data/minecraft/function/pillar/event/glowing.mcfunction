# 事件⑨：全员发光（所有存活玩家获得 15 秒发光，便于互相追踪）
title @a[team=pillar] subtitle ["\u00a7f全员发光"]
tellraw @a[team=pillar] ["\u00a76[随机事件] \u00a7e全员发光！\u00a7f所有存活玩家发光 15 秒。"]
execute as @a[team=pillar] at @s run playsound minecraft:entity.witch.drink master @s ~ ~ ~ 1 1.2 1

execute as @a[team=pillar,gamemode=survival] run effect give @s minecraft:glowing 15 0 true
