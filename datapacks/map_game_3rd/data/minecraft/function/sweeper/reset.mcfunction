
##
## 方块扫雷：清理上一场残留并初始化本场
##
schedule clear minecraft:sweeper/over/tp

function minecraft:sweeper/item/kill_drops
function minecraft:sweeper/item/clear_all

tag @a remove sweeper.current
tag @a remove sweeper.self
scoreboard players reset @a sweeper.idx
scoreboard players reset @a sweeper.rank
scoreboard players reset @a sweeper.total
scoreboard players reset @a sweeper.time

function minecraft:sweeper/board/clear
execute in minecraft:overworld run kill @e[tag=sweeper.player]
function minecraft:sweeper/cleanup/reset_board
function minecraft:sweeper/resetover
