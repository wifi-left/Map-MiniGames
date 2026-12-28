##
## 赛车：5 秒旁观结束，进入 5 秒倒计时（玩家到起点/冒险模式、生成赛车、围墙保持封闭）
##
execute unless score car.state state matches 2 run return 0
execute unless entity @a[team=car.play] run return run function minecraft:car_race/over/over

scoreboard players set car.state state 3
scoreboard players operation car.cd board = car.cfg.cd board

# 重置本局进度
scoreboard players set @a[team=car.play] car.cp 0
scoreboard players set @a[team=car.play] car.finish 0
scoreboard players set @a[team=car.play] car.rank 0
scoreboard players set @a[team=car.play] car.boost 0
scoreboard players set @a[team=car.play] car.shield 0
scoreboard players set @a[team=car.play] car.slow 0
scoreboard players set @a[team=car.play] car.speed 0
scoreboard players set @a[team=car.play] number 0
tag @a[team=car.play] remove car.finish
tag @a[team=car.play] remove car.ranked
tag @a[team=car.play] remove car.rank.pick
tag @a[team=car.play] remove car.in.finish
tag @a[team=car.play] remove car.riding
tag @a[team=car.play] remove car.band.1
tag @a[team=car.play] remove car.band.2
tag @a[team=car.play] remove car.band.3
tag @a[team=car.play] remove car.band.4
tag @a[team=car.play] remove car.band.5
tag @a[team=car.play] remove car.slow.50
tag @a[team=car.play] remove car.slow.40
execute as @a[team=car.play] store result score @s car.uid run data get entity @s UUID[0]

# 围墙保持封闭（确保重复调用安全）
execute in parkourworld run fill 637 -58 -114 646 -56 -114 minecraft:oak_fence replace air
execute in parkourworld run fill 646 -56 -103 637 -58 -103 minecraft:stone_brick_wall replace air

# 先传送到场内并设置出生点，再切冒险模式（避免跨维度/重生异常）
execute in parkourworld run tp @a[team=car.play] 642.0 -58 -108.0 -180 0
execute in parkourworld run spawnpoint @a[team=car.play] 642 -58 -108 -180 0
gamemode adventure @a[team=car.play]

# 多人起跑：在起点区域分散排列（固定 9 个槽位，统一面向 yaw 0；多余人集中在中央）
tag @a[team=car.play,gamemode=adventure] remove car.start.slot
execute in parkourworld as @a[team=car.play,gamemode=adventure,tag=!car.start.slot,limit=1,sort=nearest] run function minecraft:car_race/resetover/slot1
execute in parkourworld as @a[team=car.play,gamemode=adventure,tag=!car.start.slot,limit=1,sort=nearest] run function minecraft:car_race/resetover/slot2
execute in parkourworld as @a[team=car.play,gamemode=adventure,tag=!car.start.slot,limit=1,sort=nearest] run function minecraft:car_race/resetover/slot3
execute in parkourworld as @a[team=car.play,gamemode=adventure,tag=!car.start.slot,limit=1,sort=nearest] run function minecraft:car_race/resetover/slot4
execute in parkourworld as @a[team=car.play,gamemode=adventure,tag=!car.start.slot,limit=1,sort=nearest] run function minecraft:car_race/resetover/slot5
execute in parkourworld as @a[team=car.play,gamemode=adventure,tag=!car.start.slot,limit=1,sort=nearest] run function minecraft:car_race/resetover/slot6
execute in parkourworld as @a[team=car.play,gamemode=adventure,tag=!car.start.slot,limit=1,sort=nearest] run function minecraft:car_race/resetover/slot7
execute in parkourworld as @a[team=car.play,gamemode=adventure,tag=!car.start.slot,limit=1,sort=nearest] run function minecraft:car_race/resetover/slot8
execute in parkourworld as @a[team=car.play,gamemode=adventure,tag=!car.start.slot,limit=1,sort=nearest] run function minecraft:car_race/resetover/slot9
execute in parkourworld as @a[team=car.play,gamemode=adventure,tag=!car.start.slot] run tp @s 642 -58 -108 -180 0
tag @a[team=car.play] remove car.start.slot

execute as @a[team=car.play,gamemode=adventure] run function player:full_health
execute as @a[team=car.play,gamemode=adventure] run function minecraft:car_race/kit/give
execute as @a[team=car.play,gamemode=adventure] at @s run function minecraft:car_race/vehicle/spawn

# 状态 3 每秒显示发车灯
title @a[team=car.play] title {"text":"准备","color":"gold","bold":true}
title @a[team=car.play] subtitle {"text":"● ● ● ● ●","color":"red"}
execute as @a[team=car.play] at @s run playsound block.note_block.pling player @s ~ ~ ~ 1 1 1
