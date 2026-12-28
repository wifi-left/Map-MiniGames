##
## 赛车：调试设置检查点进度（0/1/2）
## 用法：/execute as <玩家> run function car_race/debug/set_cp {cp:1}
##
$scoreboard players set @s car.cp $(cp)
execute unless score @s car.cp matches 0..2 run scoreboard players set @s car.cp 0
$tellraw @s ["§a[赛车调试] 检查点进度已设为 $(cp)。"]
