##
## 赛车：使用道具·烟雾失明（范围内对手失明并减速 4 秒）
##
advancement revoke @s only minecraft:car_race/use_smoke
execute unless score car.state state matches 4 run return 0
execute unless entity @s[team=car.play,gamemode=adventure] run return 0
scoreboard players operation car.tmp.owner temp = @s car.uid
tag @a[team=car.play,gamemode=adventure] remove car.smoke.cand
execute as @a[team=car.play,gamemode=adventure] unless score @s car.uid = car.tmp.owner temp run tag @s add car.smoke.cand
execute at @s run particle minecraft:cloud ~ ~1 ~ 0.5 0.5 0.5 0.02 30 normal
execute at @s as @a[tag=car.smoke.cand,distance=..8] run function minecraft:car_race/item/smoke_hit
tag @a[tag=car.smoke.cand] remove car.smoke.cand
title @s actionbar {"text":"释放烟雾！范围内对手失明并减速 4 秒","color":"gray","bold":true}
execute at @s run playsound entity.wither.shoot player @s ~ ~ ~ 1 0.6 1
