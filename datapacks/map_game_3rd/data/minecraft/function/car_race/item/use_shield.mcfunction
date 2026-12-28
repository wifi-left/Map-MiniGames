##
## 赛车：使用道具·护盾（8 秒内免疫减速陷阱与追踪弹干扰）
##
advancement revoke @s only minecraft:car_race/use_shield
execute unless score car.state state matches 4 run return 0
execute unless entity @s[team=car.play,gamemode=adventure] run return 0
scoreboard players operation @s car.shield = car.cfg.shield board
title @s actionbar {"text":"护盾展开！8 秒内免疫减速陷阱与追踪弹","color":"yellow","bold":true}
execute at @s run playsound block.beacon.activate player @s ~ ~ ~ 1 1.5 1
