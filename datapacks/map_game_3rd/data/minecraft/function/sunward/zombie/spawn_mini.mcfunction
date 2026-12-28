##
## 阳光守卫战：召唤小僵尸（生命取 zcfg.hp.9、速度 3.6、伤害取 zcfg.dmg.9；执行者 = 父僵尸 @s，位置在父僵尸处）
## 继承父僵尸的路线/路点/分支，最多 2 只连续生成由调用方控制；受同屏上限约束
##
execute if score sunward.zcount board >= sunward.cfg.maxzombies board run return 0
execute at @s in minecraft:overworld run summon minecraft:zombie ~ ~ ~ {Tags:["sunward.zombie","sunward.new"],data:{sunward:{}},NoGravity:1b,Silent:1b,CustomNameVisible:1b,Invulnerable:1b,PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",drop_chances:{mainhand:0f,offhand:0f,head:0f,chest:0f,legs:0f,feet:0f},Rotation:[180f,0f],Motion:[0.0d,0.0d,0.0d],attributes:[{base:0d,id:"movement_speed"},{base:0d,id:"follow_range"},{base:0.55d,id:"scale"}]}
execute store result entity @e[tag=sunward.new,limit=1] data.sunward.zroute int 1 run data get entity @s data.sunward.zroute
execute store result entity @e[tag=sunward.new,limit=1] data.sunward.zwp int 1 run data get entity @s data.sunward.zwp
execute store result entity @e[tag=sunward.new,limit=1] data.sunward.tx int 1 run data get entity @s data.sunward.tx
execute store result entity @e[tag=sunward.new,limit=1] data.sunward.ty int 1 run data get entity @s data.sunward.ty
execute store result entity @e[tag=sunward.new,limit=1] data.sunward.tz int 1 run data get entity @s data.sunward.tz
execute if entity @s[tag=sunward.br.e] run tag @e[tag=sunward.new,limit=1] add sunward.br.e
execute if entity @s[tag=sunward.br.w] run tag @e[tag=sunward.new,limit=1] add sunward.br.w
data modify entity @e[tag=sunward.new,limit=1] data.sunward.ztype set value 9
execute store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.zcfg.hp.9 board
execute store result entity @e[tag=sunward.new,limit=1] data.sunward.maxhp int 1 run scoreboard players get sunward.zcfg.hp.9 board
execute as @e[tag=sunward.new,limit=1] run function minecraft:sunward/zombie/refresh_name
execute store result entity @e[tag=sunward.new,limit=1] data.sunward.zspd int 1 run scoreboard players get sunward.zcfg.spd.9 board
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zslow set value 0
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zspec set value 40
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zspec2 set value 0
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zvuln set value 0
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zvulnt set value 0
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zstun set value 0
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zshield set value 0
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zboost set value 0
data modify entity @e[tag=sunward.new,limit=1] data.sunward.zrevive set value 0
data modify entity @e[tag=sunward.new,limit=1] data.sunward.cd set value 0
execute as @e[tag=sunward.new,limit=1] run team join sunward @s
tag @e[tag=sunward.new] remove sunward.new
scoreboard players add sunward.zcount board 1
