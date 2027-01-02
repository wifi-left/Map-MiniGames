# 事件⑧：装备补给（所有存活玩家获得随机武器与随机护甲各 1 件）
title @a[team=pillar] subtitle ["\u00a7f装备补给"]
tellraw @a[team=pillar] ["\u00a76[随机事件] \u00a7a装备补给！\u00a7f所有存活玩家获得随机武器与护甲各 1 件。"]
execute as @a[team=pillar] at @s run playsound minecraft:item.armor.equip_iron master @s ~ ~ ~ 1 1.2 1

execute as @a[team=pillar,gamemode=survival] at @s run loot give @s loot lucky_pillar/random_weapon
execute as @a[team=pillar,gamemode=survival] at @s run loot give @s loot lucky_pillar/random_armor
