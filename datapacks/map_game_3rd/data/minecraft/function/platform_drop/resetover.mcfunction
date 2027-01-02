##
## 掉落：准备结束，正式开始（传送顶部出生点、启动计时）
##
execute unless score platform_drop.state state matches 2 run return 0
execute unless entity @a[team=platform_drop,scores={platform_drop.color=1..16}] run return run function minecraft:platform_drop/over/over

# 分配颜色与头饰
execute as @a[team=platform_drop,scores={platform_drop.color=1..16}] run function minecraft:platform_drop/color/assign_join

scoreboard players set platform_drop.state state 3
scoreboard players operation platform_drop.time board = platform_drop.limit board
gamemode adventure @a[team=platform_drop,scores={platform_drop.color=1..16}]
execute as @a[team=platform_drop,scores={platform_drop.color=1..16}] run function minecraft:platform_drop/play/tp_spawn
title @a[team=platform_drop] title {"bold":true,"color":"aqua","text":"掉落"}
title @a[team=platform_drop,scores={platform_drop.color=1..16}] subtitle {"color":"yellow","text":"开始！从顶部跳下抢占水格！"}
tellraw @a[team=platform_drop,scores={platform_drop.color=1..16}] ["§e游戏开始！§b自由跳下，落入水格得分并染色！"]
execute as @a[team=platform_drop,scores={platform_drop.color=1..16}] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1.2 1
