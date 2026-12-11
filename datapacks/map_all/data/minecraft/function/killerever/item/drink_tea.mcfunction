##
## 雪山村庄：红茶（consumable 已消耗，一次性）
##
advancement revoke @s only killerever/use_drink_tea
scoreboard players set @s killer.cold 0
function minecraft:killerever/special/cold_clamp
effect give @s minecraft:unluck 30 0 true
title @s actionbar ["§e保温 30 秒 §7· §b寒冷 §f",{"score":{"name":"@s","objective":"killer.cold"}},"§7/100"]
