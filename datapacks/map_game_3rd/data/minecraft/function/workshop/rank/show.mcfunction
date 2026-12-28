##
## 工坊大师：按名次 1..5 输出榜单（并列同名次一并输出）
##
execute if score workshop.disp.pos board matches 6.. run return 0
execute in minecraft:overworld as @e[tag=workshop.archive,tag=!workshop.pending] if score @s workshop.rank = workshop.disp.pos board run function workshop/rank/show_row
scoreboard players add workshop.disp.pos board 1
return run function workshop/rank/show
