##
## 密室杀手：手枪射击（tick 冷却 + 经验条显示）
##
execute if score @s killer.cd matches 1.. run return run playsound block.chest.locked player @s ~ ~ ~ 1 2 1
scoreboard players set @s killer.cd 100
# 开枪后立即刷新经验条（100 tick = 5 秒）
function minecraft:killerever/item/gun_cd_bar
function minecraft:killerever/item/gun_shoot
