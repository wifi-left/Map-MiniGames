##
## 激流回旋：调试设置圈数（1/2/3/5，非法值回落 3）
## 用法：/function riptide/debug/set_laps {laps:5}
##
$scoreboard players set riptide.laps board $(laps)
execute unless score riptide.laps board matches 1 unless score riptide.laps board matches 2 unless score riptide.laps board matches 3 unless score riptide.laps board matches 5 run scoreboard players set riptide.laps board 3
$tellraw @s ["§a[激流回旋调试] 圈数已设为 $(laps)（当前:",{"score":{"name":"riptide.laps","objective":"board"}}," 圈）。"]
