##
## 赛车：倒计时结束，拆除起点/终点围墙并正式开始计时（状态 4）
##
execute unless score car.state state matches 3 run return 0
execute unless entity @a[team=car.play,gamemode=adventure] run return run function minecraft:car_race/over/over

scoreboard players set car.state state 4
scoreboard players operation car.time board = car.time.limit board
scoreboard players set car.elapsed board 0
scoreboard players set car.finish.count board 0
scoreboard players set car.race.players board 0
execute as @a[team=car.play] run scoreboard players add car.race.players board 1

# 拆除起点围墙与终点围墙
execute in parkourworld run fill 637 -58 -114 646 -56 -114 air replace minecraft:oak_fence
execute in parkourworld run fill 646 -56 -103 637 -58 -103 air replace minecraft:stone_brick_wall

# 起点位于终点区域内，预打标签避免开局误计圈
tag @a[team=car.play,gamemode=adventure] add car.in.finish
scoreboard players set @a[team=car.play,gamemode=adventure] car.speed 0
function minecraft:car_race/rank/update

title @a[team=car.play] title {"text":"开始！","color":"gold","bold":true}
title @a[team=car.play] subtitle {"text":"● ● ● ● ●","color":"green"}
tellraw @a[team=car.play] ["§a比赛开始！按 ",{"keybind":"key.forward","color":"yellow"},"§a 加速，",{"keybind":"key.left","color":"yellow"},"§a/",{"keybind":"key.right","color":"yellow"},"§a 转向，",{"keybind":"key.jump","color":"yellow"},"§a 手刹。"]
execute as @a[team=car.play] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1.3 1
