##
## 掉落：落地结算后轮换到下一个顶部出生点并立即传回顶部
##
scoreboard players add @s platform_drop.spawn 1
execute if score @s platform_drop.spawn matches 8.. run scoreboard players set @s platform_drop.spawn 0
function minecraft:platform_drop/play/tp_spawn
