##
## 赛车：HUD（速度 km/h、圈数、名次、剩余时间）
##
scoreboard players operation car.tmp.spd temp = @s car.speed
scoreboard players operation car.tmp.spd temp *= car.const.72 board
scoreboard players operation car.tmp.spd temp /= car.const.1000 board
title @s actionbar [{"text":"速度 ","color":"gray"},{"score":{"name":"car.tmp.spd","objective":"temp"},"color":"aqua"},{"text":" | 圈数 ","color":"gray"},{"score":{"name":"@s","objective":"number"},"color":"yellow"},{"text":"/","color":"gray"},{"score":{"name":"car.laps.limit","objective":"board"},"color":"yellow"},{"text":" | 名次 ","color":"gray"},{"score":{"name":"@s","objective":"car.rank"},"color":"gold"},{"text":"/","color":"gray"},{"score":{"name":"car.race.players","objective":"board"},"color":"gold"},{"text":" | 剩余 ","color":"gray"},{"score":{"name":"car.time","objective":"board"},"color":"aqua"},{"text":"s","color":"aqua"}]
