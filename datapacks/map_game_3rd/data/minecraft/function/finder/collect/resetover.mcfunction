##
## 采蜜大作战：准备结束，正式开始（发工具、启动计时）
##
execute unless score finder.state state matches 2 run return 0
execute unless entity @a[tag=finder.play] run return run function minecraft:finder/collect/over
scoreboard players set finder.state state 3
team modify finder friendlyFire true
scoreboard players operation finder.time tick = finder.limit board
gamemode adventure @a[tag=finder.play]
execute in minecraft:overworld run tp @a[tag=finder.play] 120 -44 545 180 0

# 开局发放 4 个玻璃瓶与 1 把剪刀（剪刀 4 次耐久，物品自带 max_damage/damage）
execute as @a[tag=finder.play] run function minecraft:finder/collect/tools/refill
execute as @a[tag=finder.play] run effect clear @s

title @a[tag=finder.play] title {"bold":true,"color":"yellow","text":"采蜜大作战"}
title @a[tag=finder.play] subtitle {"color":"yellow","text":"开始！采蜜并交付！"}
tellraw @a[tag=finder.play] ["§e游戏开始！§b使用玻璃瓶/剪刀对蜂箱采蜜，回到交付点交付计分！"]
execute as @a[tag=finder.play] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1.2 1
