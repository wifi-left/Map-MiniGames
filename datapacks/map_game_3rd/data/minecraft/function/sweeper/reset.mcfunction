
##
## 方块扫雷：清理上一场残留并初始化本场
##
schedule clear minecraft:sweeper/over/tp

function minecraft:sweeper/item/kill_drops
function minecraft:sweeper/item/clear_all

tag @a[team=sweeper] remove sweeper.current
tag @a[team=sweeper] remove sweeper.self
scoreboard players reset @a[team=sweeper] sweeper.idx
scoreboard players reset @a[team=sweeper] sweeper.rank
scoreboard players reset @a[team=sweeper] sweeper.total
scoreboard players reset @a[team=sweeper] sweeper.time

function minecraft:sweeper/board/clear
execute in minecraft:overworld run kill @e[tag=sweeper.player]
function minecraft:sweeper/cleanup/reset_board
