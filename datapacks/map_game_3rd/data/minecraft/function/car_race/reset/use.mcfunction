##
## 赛车：返回上一检查点（使用返回物品 / 掉出场地 / 坐骑异常时调用；执行者=玩家 @s）
## 保留圈数与已过检查点进度，仅复位位置并补发返回物品
##
# 清理旧赛车
execute on vehicle if entity @s[tag=car.vehicle] run kill @s
ride @s dismount

# 按已过检查点选择复位点：2 -> 检查点2；1 -> 检查点1；0 -> 起点
execute if score @s car.cp matches 2 in parkourworld run tp @s 563 -58 -143 0 0
execute if score @s car.cp matches 1 in parkourworld run tp @s 684 -58 -89 -90 0
execute if score @s car.cp matches ..0 in parkourworld run tp @s 642.0 -58 -108.0 -180 0
scoreboard players set @s car.speed 0
tag @s remove car.in.finish
execute if score @s car.cp matches ..0 run tag @s add car.in.finish

# 生成并骑乘新赛车
execute at @s run function minecraft:car_race/vehicle/spawn

# 补发返回物品并提示
function minecraft:car_race/kit/ensure
title @s actionbar {"text":"已返回上一检查点","color":"aqua","bold":true}
execute at @s run playsound entity.enderman.teleport player @s ~ ~ ~ 1 1.2 1
