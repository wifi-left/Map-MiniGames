##
## 工坊大师：按 workshop.q 先进先出取出等待队列玩家并放入工坊（最多 16 人）
##
execute if score workshop.assign.slot board matches 16.. run return 0
execute if score workshop.qhead board > workshop.qtail board run return 0

tag @a[tag=workshop.queued] remove workshop.pick
execute as @a[tag=workshop.queued] if score @s workshop.q = workshop.qhead board run tag @s add workshop.pick
scoreboard players add workshop.qhead board 1

execute unless entity @a[tag=workshop.pick] run return run function workshop/queue/pop
execute as @a[tag=workshop.pick,limit=1] run scoreboard players operation @s workshop.slot = workshop.assign.slot board
execute as @a[tag=workshop.pick,limit=1] run function workshop/wave/prepare_player
tag @a[tag=workshop.pick] remove workshop.pick
scoreboard players add workshop.assign.slot board 1
return run function workshop/queue/pop
