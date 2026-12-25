##
## 采蜜大作战：玩家 HUD（执行者为玩家）
##
execute store result score finder.hud.b board run clear @s minecraft:honey_bottle 0
execute store result score finder.hud.c board run clear @s minecraft:honeycomb 0
execute store result score finder.hud.g board run clear @s minecraft:glass_bottle 0
title @s actionbar [{"text":"得分 ","color":"gold"},{"score":{"name":"@s","objective":"finder.score"},"color":"yellow"},{"text":" | 携带 蜂蜜瓶 ","color":"aqua"},{"score":{"name":"finder.hud.b","objective":"board"},"color":"yellow"},{"text":" 蜜脾 ","color":"aqua"},{"score":{"name":"finder.hud.c","objective":"board"},"color":"yellow"},{"text":" | 瓶 ","color":"gray"},{"score":{"name":"finder.hud.g","objective":"board"},"color":"aqua"},{"text":" | 剩余 ","color":"gray"},{"score":{"name":"finder.time","objective":"tick"},"color":"red"},{"text":"s","color":"red"}]
