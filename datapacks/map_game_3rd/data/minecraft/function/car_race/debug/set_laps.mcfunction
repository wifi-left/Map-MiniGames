##
## 赛车：调试设置圈数（1/2/3/5，非法值回落 3）
## 用法：/function car_race/debug/set_laps {laps:5}
##
$scoreboard players set car.laps.limit board $(laps)
execute unless score car.laps.limit board matches 1 unless score car.laps.limit board matches 2 unless score car.laps.limit board matches 3 unless score car.laps.limit board matches 5 run scoreboard players set car.laps.limit board 3
$tellraw @s ["§a[赛车调试] 圈数已设为 $(laps)（当前 ",{"score":{"name":"car.laps.limit","objective":"board"}}," 圈）。"]
