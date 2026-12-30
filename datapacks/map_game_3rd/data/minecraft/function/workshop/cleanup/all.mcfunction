##
## 工坊大师：整场清理（工坊锚点/展示实体/档案 marker、玩家标签/计分项、共享板值）
##
schedule clear minecraft:workshop/over/tp
execute in minecraft:overworld as @e[tag=workshop.station] at @s run function workshop/station/clear_drops
execute in minecraft:overworld run kill @e[tag=workshop.archive]
execute in minecraft:overworld run kill @e[tag=workshop.station]
function workshop/display/kill_all
clear @a[tag=workshop.wave]

tag @a remove workshop.session
tag @a remove workshop.wave
tag @a remove workshop.queued
tag @a remove workshop.played
tag @a remove workshop.pick
tag @a remove workshop.clicker
tag @a remove workshop.selftag
tag @a remove workshop.currank
tag @a remove workshop.dbg.viewer
tag @a remove workshop.gpool
tag @a remove workshop.gcur
tag @a remove workshop.bingo.dbg
execute as @a run function workshop/group/clear_gtags
scoreboard players reset @a workshop.idx
scoreboard players reset @a workshop.slot
scoreboard players reset @a workshop.done
scoreboard players reset @a workshop.score
scoreboard players reset @a workshop.time
scoreboard players reset @a workshop.rank
scoreboard players reset @a workshop.q
scoreboard players reset @a workshop.cd

function workshop/reset_board
team modify workshop friendlyFire false
team modify workshop collisionRule never
