##
## 工坊大师：整场清理（工坊锚点/展示实体/档案 marker、当前队伍玩家标签/计分项、共享板值）
##
schedule clear minecraft:workshop/over/tp
execute in minecraft:overworld as @e[tag=workshop.station] at @s run function workshop/station/clear_drops
execute in minecraft:overworld run kill @e[tag=workshop.archive]
execute in minecraft:overworld run kill @e[tag=workshop.station]
function workshop/display/kill_all
clear @a[team=workshop,scores={workshop.slot=0..15}]

tag @a[team=workshop] remove workshop.pick
tag @a[team=workshop] remove workshop.clicker
tag @a[team=workshop] remove workshop.selftag
tag @a[team=workshop] remove workshop.currank
tag @a[team=workshop] remove workshop.dbg.viewer
tag @a[team=workshop] remove workshop.gpool
tag @a[team=workshop] remove workshop.gcur
tag @a[team=workshop] remove workshop.bingo.dbg
scoreboard players reset @a[team=workshop] workshop.idx
scoreboard players reset @a[team=workshop] workshop.slot
scoreboard players reset @a[team=workshop] workshop.done
scoreboard players reset @a[team=workshop] workshop.score
scoreboard players reset @a[team=workshop] workshop.time
scoreboard players reset @a[team=workshop] workshop.rank
scoreboard players reset @a[team=workshop] workshop.q
scoreboard players reset @a[team=workshop] workshop.cd

function workshop/reset_board
team modify workshop friendlyFire false
team modify workshop collisionRule never
