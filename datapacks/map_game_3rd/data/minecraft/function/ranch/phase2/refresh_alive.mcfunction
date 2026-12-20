##
## 兽圈争霸：刷新阶段二双方存活怪物数
##
execute store result score ranch.alive.red board run execute if entity @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.red]
execute store result score ranch.alive.blue board run execute if entity @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.blue]
