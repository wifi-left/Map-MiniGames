##
## 兽圈争霸：调试设置当前阶段剩余秒数
## 用法：/function ranch/debug/set_time {seconds:10}
##
$scoreboard players set ranch.time board $(seconds)
$tellraw @s ["§a[兽圈争霸] 剩余时间已设为 $(seconds) 秒。"]
