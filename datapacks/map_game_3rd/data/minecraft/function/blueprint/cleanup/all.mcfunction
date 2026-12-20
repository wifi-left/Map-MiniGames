##
## 蓝图筑造：整场清理（档案 marker、掉落物、玩家标签/计分项/材料、共享板值）
##
schedule clear minecraft:blueprint/over/tp
execute in minecraft:overworld run kill @e[tag=blueprint.archive]
function blueprint/item/kill_drops
function blueprint/item/clear_all
clear @a *[custom_data~{blueprint_block:1}]

tag @a remove blueprint.session
tag @a remove blueprint.wave
tag @a remove blueprint.queued
tag @a remove blueprint.played
tag @a remove blueprint.pick
tag @a remove blueprint.dc.found
tag @a remove blueprint.dbg.viewer
tag @a remove blueprint.selftag
scoreboard players reset @a blueprint.idx
scoreboard players reset @a blueprint.slot
scoreboard players reset @a blueprint.done
scoreboard players reset @a blueprint.time
scoreboard players reset @a blueprint.sample
scoreboard players reset @a blueprint.rank
scoreboard players reset @a blueprint.q

function blueprint/reset_board
team modify blueprint friendlyFire false
team modify blueprint collisionRule never
