##
## 赛车：W 加速（平方衰减曲线：越接近上限加速度越小，低速->中速容易、末段明显拖尾）
## 加速度 = car.tmp.acc * (剩余空间/上限)^2，至少 1
##
scoreboard players operation car.tmp.rem temp = car.tmp.cap temp
scoreboard players operation car.tmp.rem temp -= @s car.speed
execute if score car.tmp.rem temp matches ..0 run return 0
scoreboard players operation car.tmp.accc temp = car.tmp.acc temp
# 正向行驶（速度 >= 1）按平方衰减；从 0 起步/倒车制动阶段用基础加速度
execute if score @s car.speed matches 1.. run scoreboard players operation car.tmp.accc temp *= car.tmp.rem temp
execute if score @s car.speed matches 1.. run scoreboard players operation car.tmp.accc temp /= car.tmp.cap temp
execute if score @s car.speed matches 1.. run scoreboard players operation car.tmp.accc temp *= car.tmp.rem temp
execute if score @s car.speed matches 1.. run scoreboard players operation car.tmp.accc temp /= car.tmp.cap temp
execute if score @s car.speed matches 1.. if score car.tmp.accc temp matches ..0 run scoreboard players set car.tmp.accc temp 1
scoreboard players operation @s car.speed += car.tmp.accc temp
