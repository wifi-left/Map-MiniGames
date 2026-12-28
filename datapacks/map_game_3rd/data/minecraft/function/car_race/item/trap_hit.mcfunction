##
## 赛车：减速陷阱命中（执行者=触碰对手 @s，执行位置=陷阱位置）
##
execute at @s run particle minecraft:smoke ~ ~0.5 ~ 0.3 0.3 0.3 0.02 15 normal
kill @e[type=item_display,tag=car.trap,distance=..2.5,limit=1,sort=nearest]
execute if score @s car.shield matches 1.. run return run title @s actionbar {"text":"护盾抵挡了减速陷阱！","color":"yellow","bold":true}
scoreboard players operation @s car.slow = car.cfg.slow.trap board
tag @s remove car.slow.50
tag @s remove car.slow.40
tag @s add car.slow.50
title @s actionbar {"text":"被减速陷阱命中：减速 50% 持续 3 秒","color":"red","bold":true}
execute at @s run playsound entity.slime.attack player @s ~ ~ ~ 1 1 1
