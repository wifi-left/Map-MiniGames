##
## 激流回旋：旁观准备倒计时结束，切换为冒险模式并进入固定 5 秒冒险准备阶段
## 此时起点玻璃围墙保持封闭、每局计时与完赛用时尚未开始
##
execute unless score riptide.state state matches 2 run return 0
execute unless entity @a[team=riptide] run return run function minecraft:riptide/over/over

scoreboard players set riptide.state state 3
scoreboard players set riptide.adprep board 5

# 重置本局进度（起点位于终点区域内，预打 in_finish 标签避免开局误提示）
scoreboard players set @a[team=riptide] number 0
tag @a[team=riptide] add riptide.in_finish
tag @a[team=riptide] remove riptide.in_cp
tag @a[team=riptide] remove riptide.checkpoint
tag @a[team=riptide] remove riptide.finish

# 切换冒险模式并发放装备；不打开起点玻璃围墙，计时尚未开始
gamemode adventure @a[team=riptide]
execute in parkourworld run tp @a[team=riptide] 641 -46 4 -90 0
execute as @a[team=riptide] run function player:full_health
execute as @a[team=riptide] at @s run function minecraft:riptide/kit/give

title @a[team=riptide] title {"text":"准备阶段","color":"gold","bold":true}
title @a[team=riptide] subtitle {"text":"5 秒后开始！","color":"yellow"}
execute as @a[team=riptide] at @s run playsound ui.button.click player @s ~ ~ ~ 1 1 1
