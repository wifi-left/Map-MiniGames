##
## 蓝图筑造：按名次 1..5 输出榜单（并列同名次一并输出）
##
execute if score blueprint.disp.pos board matches 6.. run return 0
execute in minecraft:overworld as @e[tag=blueprint.archive,tag=!blueprint.pending] if score @s blueprint.rank = blueprint.disp.pos board run function blueprint/rank/show_row
scoreboard players add blueprint.disp.pos board 1
return run function blueprint/rank/show
