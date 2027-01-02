##
## 蓝图筑造：按 blueprint.q 先进先出取出等待队列玩家并放入建造台（最多 16 人）
## 队列成员用 q>=1 定位（不再使用常驻玩家标签）；本 q 号无人在线时自动跳过空号
##
execute if score blueprint.assign.slot board matches 16.. run return 0
execute if score blueprint.qhead board > blueprint.qtail board run return 0

# 判断当前 qhead 是否仍有在线等待玩家
scoreboard players set blueprint.queue.ok board 0
execute as @a[team=blueprint,scores={blueprint.q=1..}] if score @s blueprint.q = blueprint.qhead board run scoreboard players set blueprint.queue.ok board 1
execute if score blueprint.queue.ok board matches 1 as @a[team=blueprint,scores={blueprint.q=1..}] if score @s blueprint.q = blueprint.qhead board run scoreboard players operation @s blueprint.slot = blueprint.assign.slot board
execute if score blueprint.queue.ok board matches 1 as @a[team=blueprint,scores={blueprint.q=1..}] if score @s blueprint.q = blueprint.qhead board run function blueprint/wave/prepare_player
scoreboard players add blueprint.qhead board 1
execute if score blueprint.queue.ok board matches 0 run return run function blueprint/queue/pop
scoreboard players add blueprint.assign.slot board 1
return run function blueprint/queue/pop
