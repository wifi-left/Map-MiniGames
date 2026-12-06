##
## 密室杀手：手枪射击（手动冷却 + actionbar 提示）
##
execute if score @s killer.cd matches 1.. run return run title @s actionbar ["§c手枪冷却中：",{"score":{"name":"@s","objective":"killer.cd"}},"s"]
scoreboard players set @s killer.cd 5
# 开枪后立即提示进入冷却
title @s actionbar ["§c手枪进入冷却：",{"score":{"name":"@s","objective":"killer.cd"}},"s"]
function minecraft:killerever/item/gun_shoot
