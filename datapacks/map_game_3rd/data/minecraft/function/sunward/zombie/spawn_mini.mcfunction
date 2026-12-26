##
## 阳光守卫战：召唤小僵尸（7 血、速度 3.6、伤害 3；执行者 = 父僵尸 @s，位置在父僵尸处）
## 继承父僵尸的路线/路点/分支，最多 2 只连续生成由调用方控制；受同屏上限约束
##
execute if score sunward.zcount board >= sunward.cfg.maxzombies board run return 0
execute at @s in minecraft:overworld run summon minecraft:zombie ~ ~ ~ {Tags:["sunward.zombie","sunward.new"],NoGravity:1b,Silent:1b,CustomNameVisible:1b,Invulnerable:1b,PersistenceRequired:1b,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",drop_chances:{mainhand:0f,offhand:0f,head:0f,chest:0f,legs:0f,feet:0f},Rotation:[180f,0f],Motion:[0.0d,0.0d,0.0d],attributes:[{base:0d,id:"movement_speed"},{base:0d,id:"follow_range"},{base:0.55d,id:"scale"}]}
scoreboard players operation @e[tag=sunward.new,limit=1] sunward.zroute = @s sunward.zroute
scoreboard players operation @e[tag=sunward.new,limit=1] sunward.zwp = @s sunward.zwp
scoreboard players operation @e[tag=sunward.new,limit=1] sunward.tx = @s sunward.tx
scoreboard players operation @e[tag=sunward.new,limit=1] sunward.ty = @s sunward.ty
scoreboard players operation @e[tag=sunward.new,limit=1] sunward.tz = @s sunward.tz
execute if entity @s[tag=sunward.br.e] run tag @e[tag=sunward.new,limit=1] add sunward.br.e
execute if entity @s[tag=sunward.br.w] run tag @e[tag=sunward.new,limit=1] add sunward.br.w
scoreboard players set @e[tag=sunward.new,limit=1] sunward.ztype 9
scoreboard players set @e[tag=sunward.new,limit=1] sunward.hp 7
scoreboard players set @e[tag=sunward.new,limit=1] sunward.maxhp 7
execute as @e[tag=sunward.new,limit=1] run function minecraft:sunward/zombie/refresh_name
scoreboard players operation @e[tag=sunward.new,limit=1] sunward.zspd = sunward.zcfg.spd.9 board
scoreboard players set @e[tag=sunward.new,limit=1] sunward.zslow 0
scoreboard players set @e[tag=sunward.new,limit=1] sunward.zspec 40
scoreboard players set @e[tag=sunward.new,limit=1] sunward.zspec2 0
scoreboard players set @e[tag=sunward.new,limit=1] sunward.zvuln 0
scoreboard players set @e[tag=sunward.new,limit=1] sunward.zvulnt 0
scoreboard players set @e[tag=sunward.new,limit=1] sunward.zstun 0
scoreboard players set @e[tag=sunward.new,limit=1] sunward.zshield 0
scoreboard players set @e[tag=sunward.new,limit=1] sunward.zboost 0
scoreboard players set @e[tag=sunward.new,limit=1] sunward.zrevive 0
scoreboard players set @e[tag=sunward.new,limit=1] sunward.cd 0
execute as @e[tag=sunward.new,limit=1] run team join sunward @s
tag @e[tag=sunward.new] remove sunward.new
scoreboard players add sunward.zcount board 1
