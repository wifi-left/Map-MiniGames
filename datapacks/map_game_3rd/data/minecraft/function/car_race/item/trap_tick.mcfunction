##
## 赛车：减速陷阱每 tick 检测（执行者=陷阱展示实体 @s）
##
scoreboard players operation car.tmp.owner temp = @s car.uid
tag @a[team=car.play,gamemode=adventure] remove car.trap.cand
execute as @a[team=car.play,gamemode=adventure] unless score @s car.uid = car.tmp.owner temp run tag @s add car.trap.cand
execute at @s as @a[tag=car.trap.cand,distance=..1.8,sort=nearest,limit=1] run function minecraft:car_race/item/trap_hit
