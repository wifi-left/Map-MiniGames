##
## 激流回旋：统计参与者、完赛人数与仍在参赛人数；仍在参赛（冒险模式）参与者 <=0 时立即提前结算；超过 3 人完赛（至少 4 人）且剩余时间超过 30 秒则缩短为 30 秒收尾
##
scoreboard players set riptide.pcount board 0
scoreboard players set riptide.active board 0
scoreboard players set riptide.finish.count board 0
execute as @a[team=riptide] run scoreboard players add riptide.pcount board 1
execute as @a[team=riptide,gamemode=adventure] run scoreboard players add riptide.active board 1
execute as @a[team=riptide,tag=riptide.finish] run scoreboard players add riptide.finish.count board 1
execute if score riptide.active board matches ..0 run return run function minecraft:riptide/over/over
execute if score riptide.finish.count board matches 4.. if score riptide.time board matches 31.. run function minecraft:riptide/step/shrink_time
