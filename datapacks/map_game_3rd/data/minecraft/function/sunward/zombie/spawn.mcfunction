##
## 阳光守卫战：在召唤区（执行者 = 召唤区 interaction @s，位置为路线起点区中心）生成僵尸
## 输入：#sunward.sp.type temp（1..8 僵尸类型）、#sunward.sp.route temp（1..3 路线）
##
execute if score sunward.zcount board >= sunward.cfg.maxzombies board run return 0

# 路线 2 在分叉点随机选择支路：1=西支路 2=东支路
scoreboard players set #sunward.sp.br temp 0
execute if score #sunward.sp.route temp matches 2 store result score #sunward.sp.br temp run random value 1..2

# 按兵种生成对应怪物外观载体（同队 sunward 由 tick 统一 team join；不启用 NoAI 以保证 Motion 生效）
execute in minecraft:overworld run function minecraft:sunward/zombie/summon_type
execute store result entity @e[tag=sunward.new,limit=1] data.sunward.ztype int 1 run scoreboard players get #sunward.sp.type temp
execute store result entity @e[tag=sunward.new,limit=1] data.sunward.zroute int 1 run scoreboard players get #sunward.sp.route temp
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zwp set value 0
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zslow set value 0
data modify entity @e[tag=sunward.new,limit=1] data.sunward.cd set value 0
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zspec set value 40
execute if score #sunward.sp.type temp matches 10..11 run data modify entity @e[tag=sunward.new,limit=1] data.sunward.zspec set value 115
execute if score #sunward.sp.type temp matches 12 run data modify entity @e[tag=sunward.new,limit=1] data.sunward.zspec set value 100
execute if score #sunward.sp.type temp matches 13..14 run data modify entity @e[tag=sunward.new,limit=1] data.sunward.zspec set value 160
execute if score #sunward.sp.type temp matches 16 run data modify entity @e[tag=sunward.new,limit=1] data.sunward.zspec set value 115
execute if score #sunward.sp.type temp matches 18 run data modify entity @e[tag=sunward.new,limit=1] data.sunward.zspec set value 115
execute if score #sunward.sp.type temp matches 20..21 run data modify entity @e[tag=sunward.new,limit=1] data.sunward.zspec set value 115
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zspec2 set value 0
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zvuln set value 0
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zvulnt set value 0
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zstun set value 0
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zshield set value 0
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zboost set value 0
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zrevive set value 0
execute if score #sunward.sp.type temp matches 12 run data modify entity @e[tag=sunward.new,limit=1] data.sunward.zshield set value 20

# 按类型写入生命与速度
execute if score #sunward.sp.type temp matches 1 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.1 board
execute if score #sunward.sp.type temp matches 2 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.2 board
execute if score #sunward.sp.type temp matches 3 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.3 board
execute if score #sunward.sp.type temp matches 4 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.4 board
execute if score #sunward.sp.type temp matches 5 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.5 board
execute if score #sunward.sp.type temp matches 6 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.6 board
execute if score #sunward.sp.type temp matches 7 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.7 board
execute if score #sunward.sp.type temp matches 8 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.8 board
execute if score #sunward.sp.type temp matches 10 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.10 board
execute if score #sunward.sp.type temp matches 11 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.11 board
execute if score #sunward.sp.type temp matches 12 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.12 board
execute if score #sunward.sp.type temp matches 13 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.13 board
execute if score #sunward.sp.type temp matches 14 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.14 board
execute if score #sunward.sp.type temp matches 15 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.15 board
execute if score #sunward.sp.type temp matches 16 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.16 board
execute if score #sunward.sp.type temp matches 17 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.17 board
execute if score #sunward.sp.type temp matches 18 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.18 board
execute if score #sunward.sp.type temp matches 19 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.19 board
execute if score #sunward.sp.type temp matches 20 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.20 board
execute if score #sunward.sp.type temp matches 21 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.21 board
execute store result entity @e[tag=sunward.new,limit=1] data.sunward.maxhp int 1 run data get entity @e[tag=sunward.new,limit=1] data.sunward.hp
execute as @e[tag=sunward.new,limit=1] run function minecraft:sunward/zombie/refresh_name
execute if score #sunward.sp.type temp matches 1 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.1 board
execute if score #sunward.sp.type temp matches 2 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.2 board
execute if score #sunward.sp.type temp matches 3 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.3 board
execute if score #sunward.sp.type temp matches 4 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.4 board
execute if score #sunward.sp.type temp matches 5 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.5 board
execute if score #sunward.sp.type temp matches 6 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.6 board
execute if score #sunward.sp.type temp matches 7 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.7 board
execute if score #sunward.sp.type temp matches 8 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.8 board
execute if score #sunward.sp.type temp matches 10 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.10 board
execute if score #sunward.sp.type temp matches 11 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.11 board
execute if score #sunward.sp.type temp matches 12 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.12 board
execute if score #sunward.sp.type temp matches 13 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.13 board
execute if score #sunward.sp.type temp matches 14 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.14 board
execute if score #sunward.sp.type temp matches 15 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.15 board
execute if score #sunward.sp.type temp matches 16 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.16 board
execute if score #sunward.sp.type temp matches 17 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.17 board
execute if score #sunward.sp.type temp matches 18 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.18 board
execute if score #sunward.sp.type temp matches 19 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.19 board
execute if score #sunward.sp.type temp matches 20 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.20 board
execute if score #sunward.sp.type temp matches 21 store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.21 board

# 路线 2 分支标签
execute if score #sunward.sp.br temp matches 1 run tag @e[tag=sunward.new,limit=1] add sunward.br.w
execute if score #sunward.sp.br temp matches 2 run tag @e[tag=sunward.new,limit=1] add sunward.br.e

# 加载初始路点目标并加入队伍 sunward（与玩家同队避免原版索敌玩家）
execute as @e[tag=sunward.new,limit=1] run function minecraft:sunward/route/set
execute as @e[tag=sunward.new,limit=1] run team join sunward @s
tag @e[tag=sunward.new] remove sunward.new
scoreboard players add sunward.zcount board 1
execute in minecraft:overworld run particle minecraft:smoke ~ ~0.5 ~ 0.4 0.4 0.4 0.02 12 normal
execute in minecraft:overworld run particle minecraft:large_smoke ~ ~0.5 ~ 0.4 0.4 0.4 0.02 8 normal
execute in minecraft:overworld run particle minecraft:poof ~ ~0.5 ~ 0.4 0.4 0.4 0.02 6 normal
