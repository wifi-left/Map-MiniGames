
##
## 方块扫雷：调试——强制完成本回合（按剩余时间结算完成奖励）
##
execute unless score sweeper.state state matches 4 run return run tellraw @s ["\u00a7c[方块扫雷调试] 仅对局进行中（state=4）可强制完成本回合。"]
tellraw @a ["\u00a7e[方块扫雷调试] 强制完成当前回合。"]
function minecraft:sweeper/round/complete
