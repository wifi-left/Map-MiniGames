##
## 赛车：空格手刹/停稳（按 car.cfg.hand 快速减速到 0，不越过 0 反向）
##
scoreboard players operation car.tmp.old temp = @s car.speed
execute if score car.tmp.old temp matches 1.. run scoreboard players operation @s car.speed -= car.cfg.hand board
execute if score car.tmp.old temp matches ..-1 run scoreboard players operation @s car.speed += car.cfg.hand board
execute if score car.tmp.old temp matches 1.. if score @s car.speed matches ..0 run scoreboard players set @s car.speed 0
execute if score car.tmp.old temp matches ..-1 if score @s car.speed matches 0.. run scoreboard players set @s car.speed 0
