##
## 雪山村庄：热红酒（consumable 已消耗，一次性）
##
advancement revoke @s only killerever/use_drink_wine
scoreboard players set @s killer.cold 0
function minecraft:killerever/special/cold_clamp
effect give @s minecraft:invisibility 3 0 true
title @s actionbar ["§d微醺 §7· §b寒冷 §f",{"score":{"name":"@s","objective":"killer.cold"}},"§7/100 §7（隐身 3 秒）"]
