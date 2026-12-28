##
## 赛车：调试设置玩家显示名次
## 用法：/execute as <玩家> run function car_race/debug/set_rank {rank:1}
##
$scoreboard players set @s car.rank $(rank)
$tellraw @s ["§a[赛车调试] 名次已设为 $(rank)。"]
