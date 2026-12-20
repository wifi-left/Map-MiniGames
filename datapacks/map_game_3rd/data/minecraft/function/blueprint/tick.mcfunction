##
## 蓝图筑造：每 tick 逻辑（由 map_main/main 在 blueprint.state 1.. 时调用）
##
execute unless score blueprint.state state matches 1..100 run return 0
function blueprint/item/kill_near
execute if score blueprint.state state matches 1 run return run function blueprint/tick/loading
execute if score blueprint.state state matches 2..4 unless entity @a[team=blueprint] run return run function blueprint/over/over
execute if score blueprint.state state matches 2 run return run function blueprint/tick/prep
execute if score blueprint.state state matches 3 run return run function blueprint/tick/play
execute if score blueprint.state state matches 4 run return run function blueprint/tick/transition
