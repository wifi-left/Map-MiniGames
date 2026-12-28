##
## 激流回旋：调试强制玩家完赛并标记（不存储用时）
## 用法：/execute as <玩家> run function riptide/debug/force_finish
##
execute unless entity @s[team=riptide] run return run tellraw @s ["§c[激流回旋调试] 执行者必须是本局参与者。"]
scoreboard players operation @s number = riptide.laps board
tag @s remove riptide.checkpoint
tag @s add riptide.finish
tag @s remove riptide.in_finish
tag @s remove riptide.in_cp
gamemode spectator @s
execute in parkourworld run tp @s 641 -46 4 -90 0
tellraw @s ["§a[激流回旋调试] 已强制标记完赛。"]
