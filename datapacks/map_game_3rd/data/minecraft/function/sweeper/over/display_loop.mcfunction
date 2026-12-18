
##
## 方块扫雷：按名次 1..5 输出榜单（并列同名次一并展示）
##
execute if score sweeper.disp.r board matches 6.. run return 0
execute as @e[tag=sweeper.player] if score @s sweeper.rank = sweeper.disp.r board run function minecraft:sweeper/over/show_row
scoreboard players add sweeper.disp.r board 1
return run function minecraft:sweeper/over/display_loop
