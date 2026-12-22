##
## 幽匿潜行：调试设置准备阶段剩余秒数
## 用法：/function sculk/debug/set_phase {seconds:5}
##
$scoreboard players set sculk.phase board $(seconds)
$tellraw @s ["§a[幽匿潜行调试] 准备阶段剩余时间已设为 $(seconds) 秒。"]
