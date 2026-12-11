##
## 雪山村庄：热可可（consumable 已消耗，一次性）
##
advancement revoke @s only killerever/use_drink_cocoa
scoreboard players remove @s killer.cold 60
function minecraft:killerever/special/cold_clamp
effect give @s minecraft:speed 10 0 true
title @s actionbar ["§b寒冷 §f",{"score":{"name":"@s","objective":"killer.cold"}},"§7/100 §a速度 I"]
