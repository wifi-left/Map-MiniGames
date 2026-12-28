##
## 赛车：追踪弹命中目标（执行者=被命中玩家 @s）
##
execute if score @s car.shield matches 1.. run return run title @s actionbar {"text":"护盾抵挡了追踪弹！","color":"yellow","bold":true}
scoreboard players operation @s car.slow = car.cfg.slow.bullet board
tag @s remove car.slow.50
tag @s remove car.slow.40
tag @s add car.slow.40
execute on vehicle at @s run tp @s ^ ^0.1 ^-0.6
title @s actionbar {"text":"被追踪弹命中：减速 40% 并击退 2 秒！","color":"red","bold":true}
execute at @s run playsound entity.experience_orb.punch player @s ~ ~ ~ 1 1 1
