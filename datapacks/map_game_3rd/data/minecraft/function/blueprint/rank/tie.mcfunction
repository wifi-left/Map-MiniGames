##
## 蓝图筑造：完成数相同时比较完成最后一张的波次内用时（较短者靠前；未完成视为并列垫底）
##
execute unless score blueprint.rank.a board matches 1.. run return 0
scoreboard players operation blueprint.rank.a board = @s blueprint.time
scoreboard players operation blueprint.rank.b board = @e[tag=blueprint.currank,limit=1] blueprint.time
execute if score blueprint.rank.a board < blueprint.rank.b board run scoreboard players add blueprint.rank.cnt board 1
