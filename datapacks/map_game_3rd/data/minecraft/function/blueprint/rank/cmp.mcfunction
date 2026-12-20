##
## 蓝图筑造：统计严格优于当前档案的其他档案数量（执行者为其他档案 marker）
##
execute if entity @s[tag=blueprint.currank] run return 0
scoreboard players operation blueprint.rank.a board = @s blueprint.done
scoreboard players operation blueprint.rank.b board = @e[tag=blueprint.currank,limit=1] blueprint.done
execute if score blueprint.rank.a board > blueprint.rank.b board run scoreboard players add blueprint.rank.cnt board 1
execute if score blueprint.rank.a board = blueprint.rank.b board run function blueprint/rank/tie
