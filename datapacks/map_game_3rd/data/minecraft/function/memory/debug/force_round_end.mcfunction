##
## 记忆配对：调试强制结束当前玩家回合（亮牌/配对阶段均可）
##
execute unless score memory.state state matches 4..5 run return run tellraw @s ["§c[记忆配对调试] 当前不在亮牌/配对阶段。"]
execute if score memory.state state matches 4 run scoreboard players set memory.state state 5
tellraw @s ["§e[记忆配对调试] 强制结束当前玩家回合。"]
function minecraft:memory/round/finish
