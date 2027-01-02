##
## 宝石大劫案：结算时清理单个玩家的携带、装备与临时状态（执行者=玩家）
##
tag @s remove gemheist.carry
tag @s remove gemheist.carry.stolen
tag @s remove gemheist.channel
tag @s remove gemheist.stealcd
tag @s remove gemheist.dead
tag @s remove gemheist.protect
scoreboard players reset @s gemheist.t
scoreboard players reset @s gemheist.code
item replace entity @s weapon.offhand with air
item replace entity @s armor.head with air
item replace entity @s hotbar.7 with air
item replace entity @s hotbar.8 with air
attribute @s minecraft:attack_damage base reset
effect clear @s
