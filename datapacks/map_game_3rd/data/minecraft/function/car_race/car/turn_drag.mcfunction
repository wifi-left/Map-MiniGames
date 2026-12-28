##
## 赛车：转弯略微降速（按住 A/D 时每 tick 额外扣当前速度 0.3%）
##
scoreboard players operation car.tmp.td temp = @s car.speed
scoreboard players operation car.tmp.td temp *= car.const.3 board
scoreboard players operation car.tmp.td temp /= car.const.1000 board
execute if score car.tmp.td temp matches ..0 run scoreboard players set car.tmp.td temp 1
scoreboard players operation @s car.speed -= car.tmp.td temp
