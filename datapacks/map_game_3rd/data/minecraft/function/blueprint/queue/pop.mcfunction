##
## 蓝图筑造：按 blueprint.q 先进先出取出等待队列玩家并放入建造台（最多 16 人）
##
execute if score blueprint.assign.slot board matches 16.. run return 0
execute if score blueprint.qhead board > blueprint.qtail board run return 0

tag @a[tag=blueprint.queued] remove blueprint.pick
execute as @a[tag=blueprint.queued] if score @s blueprint.q = blueprint.qhead board run tag @s add blueprint.pick
scoreboard players add blueprint.qhead board 1

execute unless entity @a[tag=blueprint.pick] run return run function blueprint/queue/pop
execute as @a[tag=blueprint.pick,limit=1] run scoreboard players operation @s blueprint.slot = blueprint.assign.slot board
execute as @a[tag=blueprint.pick,limit=1] run function blueprint/wave/prepare_player
tag @a[tag=blueprint.pick] remove blueprint.pick
scoreboard players add blueprint.assign.slot board 1
return run function blueprint/queue/pop
