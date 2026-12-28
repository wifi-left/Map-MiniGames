##
## 赛车：无输入时自然滑行减速
##
execute if score @s car.speed matches 1.. run scoreboard players operation @s car.speed -= car.cfg.drag board
execute if score @s car.speed matches ..-1 run scoreboard players operation @s car.speed += car.cfg.drag board
