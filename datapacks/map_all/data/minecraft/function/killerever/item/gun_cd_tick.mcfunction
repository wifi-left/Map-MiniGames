##
## 密室杀手：手枪冷却每 tick 递减（100 tick = 5 秒）
## 以冷却中的玩家为 @s 执行
##
scoreboard players remove @s killer.cd 1
execute if score @s killer.cd matches 0 run return run function minecraft:killerever/item/gun_cd_end
function minecraft:killerever/item/gun_cd_bar
