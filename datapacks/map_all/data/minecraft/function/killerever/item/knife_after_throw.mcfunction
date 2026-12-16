##
## 密室杀手：丢出飞刀后的空剑处理（以投掷者为 @s）
## 若当前有空剑机会且背包里没有空剑，则在副手放空剑
##
scoreboard players set killer.tmp.empty temp 0
execute store result score killer.tmp.empty temp run clear @s paper[custom_data~{killer_item:"knife_empty"}] 0
execute if score killer.tmp.empty temp matches 1.. run return 0
execute unless score @s killer.knife.charge matches 1.. run return 0
function minecraft:killerever/item/knife_put_empty
