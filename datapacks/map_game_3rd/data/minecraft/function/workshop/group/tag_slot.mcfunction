##
## 工坊大师：按执行者 workshop.slot(0..15) 打上对应的队伍槽位标签 workshop.g<slot>
##
function workshop/group/clear_gtags
execute if score @s workshop.slot matches 0 run tag @s add workshop.g0
execute if score @s workshop.slot matches 1 run tag @s add workshop.g1
execute if score @s workshop.slot matches 2 run tag @s add workshop.g2
execute if score @s workshop.slot matches 3 run tag @s add workshop.g3
execute if score @s workshop.slot matches 4 run tag @s add workshop.g4
execute if score @s workshop.slot matches 5 run tag @s add workshop.g5
execute if score @s workshop.slot matches 6 run tag @s add workshop.g6
execute if score @s workshop.slot matches 7 run tag @s add workshop.g7
execute if score @s workshop.slot matches 8 run tag @s add workshop.g8
execute if score @s workshop.slot matches 9 run tag @s add workshop.g9
execute if score @s workshop.slot matches 10 run tag @s add workshop.g10
execute if score @s workshop.slot matches 11 run tag @s add workshop.g11
execute if score @s workshop.slot matches 12 run tag @s add workshop.g12
execute if score @s workshop.slot matches 13 run tag @s add workshop.g13
execute if score @s workshop.slot matches 14 run tag @s add workshop.g14
execute if score @s workshop.slot matches 15 run tag @s add workshop.g15
