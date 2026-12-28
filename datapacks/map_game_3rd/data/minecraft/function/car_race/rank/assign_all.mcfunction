##
## 赛车：结算时把未完赛玩家按进度从高到低依次写最终名次 car.rank（并列同名次）
##
execute unless entity @a[team=car.play,tag=!car.finish,tag=!car.ranked] run return 0
scoreboard players set car.rank.max board -1
execute as @a[team=car.play,tag=!car.finish,tag=!car.ranked] run function minecraft:car_race/rank/per
execute as @a[team=car.play,tag=!car.finish,tag=!car.ranked] if score @s car.rank = car.rank.max board run tag @s add car.rank.pick
scoreboard players set car.tmp.tie board 0
execute as @a[tag=car.rank.pick] run scoreboard players add car.tmp.tie board 1
execute as @a[tag=car.rank.pick] run scoreboard players operation @s car.rank = car.tmp.next board
tag @a[tag=car.rank.pick] add car.ranked
tag @a[tag=car.rank.pick] remove car.rank.pick
scoreboard players operation car.tmp.next board += car.tmp.tie board
function minecraft:car_race/rank/assign_all
