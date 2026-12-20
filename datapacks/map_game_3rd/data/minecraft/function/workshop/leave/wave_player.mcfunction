##
## 工坊大师：中途离场的波次玩家清理（执行者为玩家）
##
execute if score @s workshop.idx matches 1.. run function workshop/archive/sync_self
execute if score @s workshop.idx matches 1.. run function workshop/archive/deactivate
execute if score @s workshop.slot matches 0..15 run function workshop/display/neutral_self
execute if score @s workshop.slot matches 0..15 run function workshop/station/clear_by_self
tag @s remove workshop.wave
scoreboard players reset @s workshop.slot
scoreboard players reset @s workshop.cd
clear @s
effect clear @s
recipe take @s *
