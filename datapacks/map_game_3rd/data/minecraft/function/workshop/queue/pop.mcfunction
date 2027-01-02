##
## 工坊大师：从等待队列按 q 先进先出整组出队并放入工坊（最多 16 个槽位/队）
## 组队模式下同一队伍成员共享同一个 q，会整批进入同一个工坊槽位；个人模式下每人 q 唯一，行为不变
##
execute if score workshop.assign.slot board matches 16.. run return 0
execute if score workshop.qhead board > workshop.qtail board run return 0

tag @a[team=workshop,scores={workshop.q=1..}] remove workshop.pick
execute as @a[team=workshop,scores={workshop.q=1..}] if score @s workshop.q = workshop.qhead board run tag @s add workshop.pick
scoreboard players add workshop.qhead board 1

execute unless entity @a[tag=workshop.pick] run return run function workshop/queue/pop
execute as @a[tag=workshop.pick] run scoreboard players operation @s workshop.slot = workshop.assign.slot board
execute as @a[tag=workshop.pick] run function workshop/wave/prepare_player
tag @a[tag=workshop.pick] remove workshop.pick
scoreboard players add workshop.assign.slot board 1
return run function workshop/queue/pop
