##
## 密室杀手：右键空剑（consumable 已消耗空剑）
## 成功则收回本人在外的全部飞刀；没有可收的刀时返还空剑
##
advancement revoke @s only killerever/use_empty_knife
execute unless score killer.state state matches 2 run function minecraft:killerever/item/knife_put_empty
execute unless score killer.state state matches 2 run return 0
function minecraft:killerever/item/knife_recall
