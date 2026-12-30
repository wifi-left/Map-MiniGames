##
## 工坊大师：波次结束时归档单名上场玩家并转为旁观（执行者为玩家）
##
execute if score @s workshop.idx matches 1.. run function workshop/archive/sync_self
execute if score @s workshop.idx matches 1.. run function workshop/archive/deactivate
tag @s remove workshop.wave
function workshop/group/clear_gtags
scoreboard players reset @s workshop.slot
scoreboard players reset @s workshop.cd
clear @s
effect clear @s
recipe take @s *
gamemode spectator @s
execute in minecraft:overworld run tp @s -578.5 -30 448.5 0 45
