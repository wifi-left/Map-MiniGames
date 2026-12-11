##
## 雪山村庄：牛奶（consumable 已消耗，一次性）
##
advancement revoke @s only killerever/use_drink_milk
scoreboard players remove @s killer.cold 30
function minecraft:killerever/special/cold_clamp
title @s actionbar ["§b寒冷 §f",{"score":{"name":"@s","objective":"killer.cold"}},"§7/100"]
