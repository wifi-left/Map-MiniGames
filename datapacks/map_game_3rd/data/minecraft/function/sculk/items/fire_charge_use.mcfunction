##
## 幽匿潜行：使用火焰弹（进度触发，执行者为使用物品的玩家）
##
advancement revoke @s only sculk/use_fire_charge
execute unless score sculk.state state matches 3..99 run return 0
execute unless entity @s[team=sculk,scores={sculk.gems=0..},tag=!sculk.escaped,tag=!sculk.dead,gamemode=adventure] run return 0
function minecraft:sculk/items/fire_charge_cast
