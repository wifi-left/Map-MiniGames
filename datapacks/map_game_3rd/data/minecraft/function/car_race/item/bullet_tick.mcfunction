##
## 赛车：追踪弹每 tick 追踪最近对手并前进（执行者=追踪弹展示实体 @s）
##
scoreboard players remove @s car.pt 1
execute if score @s car.pt matches ..0 run kill @s
execute if score @s car.pt matches ..0 run return 0
scoreboard players operation car.tmp.owner temp = @s car.uid
tag @a[team=car.play,gamemode=adventure] remove car.bullet.cand
execute as @a[team=car.play,gamemode=adventure] unless score @s car.uid = car.tmp.owner temp run tag @s add car.bullet.cand
execute at @s if entity @a[tag=car.bullet.cand,distance=..35] run tp @s ~ ~ ~ facing entity @a[tag=car.bullet.cand,distance=..35,sort=nearest,limit=1] feet
execute at @s if entity @a[tag=car.bullet.cand,distance=..35] run tp @s ^ ^ ^0.8
execute at @s if entity @a[tag=car.bullet.cand,distance=..1.8] run function minecraft:car_race/item/bullet_detonate
