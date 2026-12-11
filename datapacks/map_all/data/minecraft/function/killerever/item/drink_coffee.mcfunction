##
## 雪山村庄：咖啡（consumable 已消耗，一次性）
##
advancement revoke @s only killerever/use_drink_coffee
scoreboard players remove @s killer.cold 60
function minecraft:killerever/special/cold_clamp
effect give @s minecraft:speed 8 1 true
effect give @s minecraft:jump_boost 8 0 true
title @s actionbar ["§b寒冷 §f",{"score":{"name":"@s","objective":"killer.cold"}},"§7/100 §a速度 II + 跳跃 I"]
