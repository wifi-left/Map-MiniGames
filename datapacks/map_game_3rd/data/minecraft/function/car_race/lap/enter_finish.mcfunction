##
## 赛车：进入起点/终点区域（边缘触发；需按顺序通过检查点 1 -> 检查点 2 才计圈）
##
tag @s add car.in.finish
execute if score @s car.cp matches 2 run return run function minecraft:car_race/lap/complete
execute if score @s car.cp matches ..1 run title @s actionbar {"text":"漏过检查点：请先按顺序通过检查点 1 → 检查点 2","color":"red"}
