##
## 赛车：判断玩家 hotbar 是否有空位（hotbar.8 固定放返回物品，检测 0..7 号槽）
##
execute unless items entity @s hotbar.0 * run return 1
execute unless items entity @s hotbar.1 * run return 1
execute unless items entity @s hotbar.2 * run return 1
execute unless items entity @s hotbar.3 * run return 1
execute unless items entity @s hotbar.4 * run return 1
execute unless items entity @s hotbar.5 * run return 1
execute unless items entity @s hotbar.6 * run return 1
execute unless items entity @s hotbar.7 * run return 1
return fail
