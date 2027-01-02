##
## 蓝图筑造：整场清理（档案 marker、掉落物、当前队伍玩家标签/计分项/材料、共享板值）
##
schedule clear minecraft:blueprint/over/tp
execute in minecraft:overworld run kill @e[tag=blueprint.archive]
function blueprint/item/kill_drops
function blueprint/item/clear_all
clear @a[team=blueprint] *[custom_data~{blueprint_block:1}]

tag @a[team=blueprint] remove blueprint.dbg.viewer
tag @a[team=blueprint] remove blueprint.selftag
scoreboard players reset @a[team=blueprint] blueprint.idx
scoreboard players reset @a[team=blueprint] blueprint.slot
scoreboard players reset @a[team=blueprint] blueprint.done
scoreboard players reset @a[team=blueprint] blueprint.time
scoreboard players reset @a[team=blueprint] blueprint.sample
scoreboard players reset @a[team=blueprint] blueprint.rank
scoreboard players reset @a[team=blueprint] blueprint.q

function blueprint/reset_board
team modify blueprint friendlyFire false
team modify blueprint collisionRule never
