##
## 工坊大师：每秒清理已掉线重连但档案已停用的上场玩家（移出本波为旁观，成绩保留）
##
execute unless score @s workshop.idx matches 1.. run return 0
scoreboard players set workshop.complete.ok board 0
scoreboard players operation workshop.complete.idx board = @s workshop.idx
execute in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.complete.idx board if score @s workshop.active matches 1 run scoreboard players set workshop.complete.ok board 1
execute if score workshop.complete.ok board matches 1 run return 0
execute if score @s workshop.slot matches 0..15 run function workshop/display/neutral_self
tag @s remove workshop.wave
scoreboard players reset @s workshop.slot
scoreboard players reset @s workshop.cd
clear @s
effect clear @s
gamemode spectator @s
execute in minecraft:overworld run tp @s -578.5 -30 448.5 0 45
tellraw @s ["§7你已掉线离场，本波成绩已保留，请等待结算。"]
