##
## 赛车：追踪弹命中判定（执行者=追踪弹展示实体 @s）
##
tag @a[tag=car.bullet.cand,distance=..1.8,sort=nearest,limit=1] add car.bullet.target
execute as @a[tag=car.bullet.target,limit=1] run function minecraft:car_race/item/bullet_hit
kill @s
tag @a[tag=car.bullet.target] remove car.bullet.target
