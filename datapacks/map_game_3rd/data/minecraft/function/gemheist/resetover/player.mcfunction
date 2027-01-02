##
## 宝石大劫案：准备阶段初始化单个参与者（执行者=玩家）
##
clear @s
effect clear @s
item replace entity @s weapon.offhand with air
tag @s remove gemheist.carry
tag @s remove gemheist.carry.stolen
tag @s remove gemheist.channel
tag @s remove gemheist.stealcd
tag @s remove gemheist.dead
tag @s remove gemheist.protect
scoreboard players reset @s gemheist.t
scoreboard players reset @s gemheist.code
gamemode spectator @s
