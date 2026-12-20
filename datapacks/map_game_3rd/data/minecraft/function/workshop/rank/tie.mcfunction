##
## 工坊大师：完成数相同时比较完成最后一单的波次内用时（较短者靠前；未完成视为并列垫底）
##
execute unless score workshop.rank.a board matches 1.. run return 0
scoreboard players operation workshop.rank.a board = @s workshop.time
scoreboard players operation workshop.rank.b board = @e[tag=workshop.currank,limit=1] workshop.time
execute if score workshop.rank.a board < workshop.rank.b board run scoreboard players add workshop.rank.cnt board 1
