##
## 密室杀手：击杀平民/侦探后奖励空剑机会（不可累计，最多 1 次）
## 以击杀者为 @s 执行
##
scoreboard players set killer.tmp.newreward temp 0
execute unless score @s killer.knife.charge matches 1.. run scoreboard players set killer.tmp.newreward temp 1
scoreboard players set @s killer.knife.charge 1
execute if score killer.tmp.newreward temp matches 1 run tellraw @s ["§a击杀奖励：获得一次空剑收回机会。"]
# 已有空剑就不再重复生成
scoreboard players set killer.tmp.empty temp 0
execute store result score killer.tmp.empty temp run clear @s paper[custom_data~{killer_item:"knife_empty"}] 0
execute if score killer.tmp.empty temp matches 1.. run return 0
# 手里还拿着飞刀（近战击杀）：只记录次数，下次丢出时再生成空剑
execute if items entity @s weapon.mainhand paper[custom_data~{killer_item:"knife"}] run return 0
execute if items entity @s weapon.offhand paper[custom_data~{killer_item:"knife"}] run return 0
# 飞刀在外/刀格为空：立即在副手补上空剑（副手占用时放到背包空位）
function minecraft:killerever/item/knife_put_empty
