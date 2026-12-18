
##
## 方块扫雷：调试——强制结束当前回合并轮到下一位（保留当前已得分）
##
execute unless score sweeper.state state matches 4 run return run tellraw @s ["\u00a7c[方块扫雷调试] 仅对局进行中（state=4）可强制轮到下一位。"]
tellraw @a ["\u00a7e[方块扫雷调试] 强制结束当前回合并切换到下一位玩家。"]
function minecraft:sweeper/round/finish
