##
## 记忆配对：调试设置当前轮次
## 用法：/function memory/debug/set_round {round:2}
##
$scoreboard players set memory.round board $(round)
$tellraw @s ["§a[记忆配对调试] 当前轮次已设为 $(round)。"]
