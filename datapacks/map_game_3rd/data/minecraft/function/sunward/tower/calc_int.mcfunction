##
## 阳光守卫战：按装置等级缩放施法间隔（读取/写回 @s sunward.cd）
## Lv1 不变；Lv2 = ceil(cd×3/4)；Lv3 = ceil(cd×1/2)
##
execute if score @s sunward.lvl matches 2 run scoreboard players operation @s sunward.cd *= sunward.c.3 board
execute if score @s sunward.lvl matches 2 run scoreboard players add @s sunward.cd 3
execute if score @s sunward.lvl matches 2 run scoreboard players operation @s sunward.cd /= sunward.c.4 board
execute if score @s sunward.lvl matches 3 run scoreboard players add @s sunward.cd 1
execute if score @s sunward.lvl matches 3 run scoreboard players operation @s sunward.cd /= sunward.c.2 board
