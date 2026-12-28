##
## 赛车：把本玩家进度写入 car.rank（临时作为进度值）
##
scoreboard players operation @s car.rank = @s number
scoreboard players operation @s car.rank *= car.const.10 board
scoreboard players operation @s car.rank += @s car.cp
