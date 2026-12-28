##
## 激流回旋：冒险准备阶段结束，打开起点玻璃围墙并正式开始比赛（同时出发、开始计时）
##
execute unless score riptide.state state matches 3 run return 0
execute unless entity @a[team=riptide,gamemode=adventure] run return run function minecraft:riptide/over/over

scoreboard players set riptide.state state 4
scoreboard players set riptide.adprep board 0
scoreboard players operation riptide.time board = riptide.limit board
scoreboard players set riptide.elapsed board 0
scoreboard players set riptide.finish.count board 0

# 打开起点玻璃等待围墙
execute in parkourworld run fill 640 -41 -1 640 -47 9 air replace glass
execute in parkourworld run fill 643 -47 9 643 -41 -1 air replace glass

title @a[team=riptide] title {"text":"开始！","color":"gold","bold":true}
title @a[team=riptide] subtitle {"text":"冲过检查点再回终点计圈！","color":"yellow"}
execute as @a[team=riptide] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1.2 1
