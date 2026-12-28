##
## 赛车：使用“返回上一检查点”物品（consume_item 进度触发）
## 保留圈数与检查点进度，仅复位位置并自动补发
##
advancement revoke @s only minecraft:car_race/use_return
execute unless score car.state state matches 4 run return 0
execute unless entity @s[team=car.play,gamemode=adventure] run return 0
execute if score @s car.finish matches 0 run function minecraft:car_race/reset/use
