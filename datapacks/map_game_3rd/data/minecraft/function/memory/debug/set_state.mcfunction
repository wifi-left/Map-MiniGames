##
## 记忆配对：调试设置游戏状态
## 用法：/function memory/debug/set_state {state:4}
##
$scoreboard players set memory.state state $(state)
$tellraw @s ["§a[记忆配对调试] state 已设为 $(state)。"]
