
##
## 方块扫雷：调试——重置当前回合的雷区与倒计时（保留当前玩家与累计分）
##
execute unless score sweeper.state state matches 4 run return run tellraw @s ["\u00a7c[方块扫雷调试] 仅对局进行中（state=4）可重置本回合。"]
function minecraft:sweeper/gen/round
scoreboard players operation sweeper.time board = sweeper.limit board
scoreboard players set sweeper.tmp.20 temp 20
scoreboard players operation sweeper.time board *= sweeper.tmp.20 temp
tellraw @a ["\u00a7a[方块扫雷调试] 已重置当前回合雷区与倒计时。"]
