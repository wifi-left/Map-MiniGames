##
## 赛车：S 减速 / 倒车（正向先刹车；倒车加速度同样按剩余空间曲线衰减）
##
scoreboard players set car.tmp.wasfwd temp 0
execute if score @s car.speed matches 1.. run scoreboard players set car.tmp.wasfwd temp 1
execute if score @s car.speed matches 1.. run scoreboard players operation @s car.speed -= car.cfg.brake board
execute if score @s car.speed matches 1.. run return 0
# 原本在正向、刹车后 <=0：停到 0，不立刻反向
execute if score car.tmp.wasfwd temp matches 1 run scoreboard players set @s car.speed 0
execute if score car.tmp.wasfwd temp matches 1 run return 0
# speed <= 0：倒车目标 -rev，剩余空间 = rev - |speed|
scoreboard players operation car.tmp.abs temp = @s car.speed
scoreboard players operation car.tmp.abs temp *= car.const.m1 board
scoreboard players operation car.tmp.rem temp = car.cfg.rev board
scoreboard players operation car.tmp.rem temp -= car.tmp.abs temp
execute if score car.tmp.rem temp matches ..0 run return 0
scoreboard players operation car.tmp.accc temp = car.tmp.acc temp
scoreboard players operation car.tmp.accc temp *= car.tmp.rem temp
scoreboard players operation car.tmp.accc temp /= car.cfg.rev board
scoreboard players operation car.tmp.accc temp *= car.tmp.rem temp
scoreboard players operation car.tmp.accc temp /= car.cfg.rev board
execute if score car.tmp.accc temp matches ..0 run scoreboard players set car.tmp.accc temp 1
scoreboard players operation @s car.speed -= car.tmp.accc temp
