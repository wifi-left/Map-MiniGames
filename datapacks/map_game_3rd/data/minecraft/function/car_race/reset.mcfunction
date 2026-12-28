##
## 赛车：清理上一场并初始化本场（静态场地，不做 clone）
##
schedule clear minecraft:car_race/try_reset
function minecraft:car_race/setup
function minecraft:car_race/cleanup/world
execute in parkourworld run forceload remove 514 -236 769 19
function minecraft:car_race/reset_board
function minecraft:car_race/cleanup/players

# 统计参与者；无人则中止
scoreboard players set car.pcount board 0
execute as @a[team=car.play] run scoreboard players add car.pcount board 1
execute if score car.pcount board matches ..0 run return run function minecraft:car_race/abort

# 重置参与者进度
scoreboard players set @a[team=car.play] car.cp 0
scoreboard players set @a[team=car.play] car.finish 0
scoreboard players set @a[team=car.play] car.rank 0
scoreboard players set @a[team=car.play] car.boost 0
scoreboard players set @a[team=car.play] car.shield 0
scoreboard players set @a[team=car.play] car.slow 0
scoreboard players reset @a[team=car.play] car.speed
scoreboard players reset @a[team=car.play] number
execute as @a[team=car.play] store result score @s car.uid run data get entity @s UUID[0]
tag @a[team=car.play] remove car.finish
tag @a[team=car.play] remove car.ranked
tag @a[team=car.play] remove car.rank.pick
tag @a[team=car.play] remove car.in.finish
tag @a[team=car.play] remove car.riding
tag @a[team=car.play] remove car.slow.50
tag @a[team=car.play] remove car.slow.40

# 所有参与者先旁观等待，起点/终点围墙保持封闭
execute in parkourworld run tp @a[team=car.play] 642.0 -58 -108.0 -180 0
execute in parkourworld run gamemode spectator @a[team=car.play]
execute in parkourworld run fill 637 -58 -114 646 -56 -114 minecraft:oak_fence replace air
execute in parkourworld run fill 646 -56 -103 637 -58 -103 minecraft:stone_brick_wall replace air

# 放置 22 个道具展示点（展示实体由代码放置）
function minecraft:car_race/points/spawn_all

# 进入 5 秒旁观看场地阶段
scoreboard players operation car.prep board = car.cfg.prep board
scoreboard players set car.state state 2
title @a[team=car.play] title {"bold":true,"color":"aqua","text":"赛车"}
title @a[team=car.play] subtitle [{"score":{"name":"car.prep","objective":"board"},"color":"yellow"},{"text":" 秒后开始准备","color":"yellow"}]
tellraw @a[team=car.play] ["\n ",{"bold":true,"color":"aqua","text":"赛车"},"§6：游戏即将开始...\n提示：\n- \u00a7b蓝色羊毛\u00a76：加速；\n- \u00a77黑色羊毛\u00a76：减速\n经过道具点将会自动拾取道具，你可以右键使用它们！\n"]
