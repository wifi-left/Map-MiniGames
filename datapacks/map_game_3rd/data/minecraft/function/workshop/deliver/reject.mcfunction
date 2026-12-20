##
## 工坊大师：交付台拒绝非当前订单物品（宏，参数来自 cur；不消耗物品）
##
scoreboard players set @s workshop.cd 5
$tellraw @s ["§c这不是当前订单所需物品！当前需要：§e$(name)"]
playsound entity.villager.no player @s ~ ~ ~ 1 0.8 1
