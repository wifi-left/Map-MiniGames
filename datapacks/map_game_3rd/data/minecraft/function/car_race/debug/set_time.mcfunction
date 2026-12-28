##
## 赛车：调试设置时长（同时更新当前剩余秒数）
## 用法：/function car_race/debug/set_time {seconds:10}
##
$scoreboard players set car.time.limit board $(seconds)
$scoreboard players set car.time board $(seconds)
$tellraw @s ["§a[赛车调试] 时长/剩余时间已设为 $(seconds) 秒。"]
