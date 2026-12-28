##
## 赛车：调试设置玩家当前速度
## 用法：/execute as <玩家> run function car_race/debug/set_speed {speed:400}
##
$scoreboard players set @s car.speed $(speed)
$tellraw @s ["§a[赛车调试] 速度已设为 $(speed)。"]
