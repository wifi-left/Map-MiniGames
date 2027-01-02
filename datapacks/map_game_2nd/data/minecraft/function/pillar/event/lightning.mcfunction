# 事件⑦：雷击（随机一名存活玩家脚下落雷）
title @a[team=pillar] subtitle ["\u00a7f雷击"]
tellraw @a[team=pillar] ["\u00a76[随机事件] \u00a7c雷击！\u00a7f随机一名存活玩家脚下将落雷。"]
execute as @a[team=pillar] at @s run playsound minecraft:entity.lightning_bolt.thunder master @s ~ ~ ~ 1 1 1

tag @a[team=pillar,gamemode=survival] remove pillar.event.target
tag @a[team=pillar,gamemode=survival,limit=1,sort=random] add pillar.event.target
execute as @a[tag=pillar.event.target,limit=1] at @s run summon minecraft:lightning_bolt ~ ~ ~
tag @a[tag=pillar.event.target] remove pillar.event.target
