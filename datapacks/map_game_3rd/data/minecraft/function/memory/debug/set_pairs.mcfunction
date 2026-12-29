##
## 记忆配对：调试设置剩余对数
## 用法：/function memory/debug/set_pairs {pairs:3}
##
$scoreboard players set memory.pairs_left board $(pairs)
$tellraw @s ["§a[记忆配对调试] 剩余对数已设为 $(pairs)。"]
