##
## 阳光守卫战：根据僵尸当前路线与分支设置下一路点目标（执行者 = 僵尸 @s）
## 路线编号：1=西侧召唤区（西巷→西楼梯）；2=中间（到 z=49.5 分叉，西支路 br.w / 东支路 br.e）；3=东侧（东巷→东楼梯）
##
execute store result score #sunward.d.zroute temp run data get entity @s data.sunward.zroute
execute if score #sunward.d.zroute temp matches 1 run function minecraft:sunward/route/r1
execute if score #sunward.d.zroute temp matches 2 if entity @s[tag=sunward.br.e] run function minecraft:sunward/route/r2e
execute if score #sunward.d.zroute temp matches 2 if entity @s[tag=sunward.br.w] run function minecraft:sunward/route/r2w
execute if score #sunward.d.zroute temp matches 3 run function minecraft:sunward/route/r3
