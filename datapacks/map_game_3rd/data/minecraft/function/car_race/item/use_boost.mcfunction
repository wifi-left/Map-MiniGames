##
## 赛车：使用道具·冲刺加速（5 秒内速度/加速度 +35%）
##
advancement revoke @s only minecraft:car_race/use_boost
execute unless score car.state state matches 4 run return 0
execute unless entity @s[team=car.play,gamemode=adventure] run return 0
scoreboard players operation @s car.boost = car.cfg.boost board
title @s actionbar {"text":"冲刺加速！5 秒内速度与加速提升 35%","color":"aqua","bold":true}
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1.8 1
