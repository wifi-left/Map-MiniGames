##
## 工坊大师：计算 auto 组队档的每队人数上限 = ceil(workshop.pcount / 16)，下限 1
##
scoreboard players operation workshop.team.cap board = workshop.pcount board
scoreboard players add workshop.team.cap board 15
scoreboard players set workshop.tmp.16 temp 16
scoreboard players operation workshop.team.cap board /= workshop.tmp.16 temp
execute unless score workshop.team.cap board matches 1.. run scoreboard players set workshop.team.cap board 1
