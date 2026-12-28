##
## 赛车：玩家中途离场清理（由 player:cleartags 调用）
##
execute unless score car.state state matches 1..99 run return 0
execute unless entity @s[team=car.play] run return 0
execute on vehicle if entity @s[tag=car.vehicle] run kill @s
ride @s dismount
clear @s
effect clear @s
item replace entity @s hotbar.8 with air
tag @s remove car.finish
tag @s remove car.ranked
tag @s remove car.rank.pick
tag @s remove car.in.finish
tag @s remove car.riding
tag @s remove car.attached
tag @s remove car.picked
tag @s remove car.band.1
tag @s remove car.band.2
tag @s remove car.band.3
tag @s remove car.band.4
tag @s remove car.band.5
tag @s remove car.slow.50
tag @s remove car.slow.40
scoreboard players reset @s car.cp
scoreboard players reset @s car.finish
scoreboard players reset @s car.rank
scoreboard players reset @s car.boost
scoreboard players reset @s car.shield
scoreboard players reset @s car.slow
scoreboard players reset @s car.uid
scoreboard players reset @s car.speed
scoreboard players reset @s number
advancement revoke @s only minecraft:car_race/use_return
advancement revoke @s only minecraft:car_race/use_boost
advancement revoke @s only minecraft:car_race/use_shield
advancement revoke @s only minecraft:car_race/use_trap
advancement revoke @s only minecraft:car_race/use_homing
advancement revoke @s only minecraft:car_race/use_smoke
