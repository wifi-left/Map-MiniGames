##
## 记忆配对：调试设置准备/亮牌剩余秒数
## 用法：/function memory/debug/set_phase {seconds:3}
##
$scoreboard players set memory.phase board $(seconds)
$tellraw @s ["§a[记忆配对调试] phase 已设为 $(seconds) 秒。"]
