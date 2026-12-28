##
## 赛车：把坐骑 data.rank 写回玩家 car.rank
##
execute on vehicle store result score car.tmp.r temp run data get entity @s data.rank 1
scoreboard players operation @s car.rank = car.tmp.r temp
