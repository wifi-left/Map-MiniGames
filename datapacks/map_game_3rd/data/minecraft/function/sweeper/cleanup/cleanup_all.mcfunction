
##
## 方块扫雷：整场清理（棋盘、实体、物品、玩家标签与计分、共享板值）
##
schedule clear minecraft:sweeper/over/tp
function minecraft:sweeper/board/clear
execute in minecraft:overworld run kill @e[tag=sweeper.player]
function minecraft:sweeper/item/kill_drops
function minecraft:sweeper/item/clear_all

tag @a[team=sweeper] remove sweeper.current
tag @a[team=sweeper] remove sweeper.self
scoreboard players reset @a[team=sweeper] sweeper.idx
scoreboard players reset @a[team=sweeper] sweeper.rank
scoreboard players reset @a[team=sweeper] sweeper.total
scoreboard players reset @a[team=sweeper] sweeper.time

function minecraft:sweeper/cleanup/reset_board
scoreboard players set sweeper.pcount board 0
team modify sweeper friendlyFire false
team modify sweeper collisionRule never
execute in minecraft:overworld run forceload remove -459 281 -445 295
