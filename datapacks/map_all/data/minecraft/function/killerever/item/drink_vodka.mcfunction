##
## 雪山村庄：伏特加（consumable 已消耗，一次性）
##
advancement revoke @s only killerever/use_drink_vodka
scoreboard players add @s killer.cold 40
function minecraft:killerever/special/cold_clamp
effect give @s minecraft:speed 10 1 true
title @s actionbar ["§c寒冷 §f",{"score":{"name":"@s","objective":"killer.cold"}},"§7/100 §a速度 II"]
