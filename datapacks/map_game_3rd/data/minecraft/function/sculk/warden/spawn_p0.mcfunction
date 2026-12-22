##
## 幽匿潜行：在检测点 0 上方生成模拟监守者 (-340, -42, 200)
##
scoreboard players set sculk.sh.0 board 0
scoreboard players operation sculk.wd.0 board = sculk.cfg.warden_life board
scoreboard players set sculk.wd.sec.tmp board 20
scoreboard players operation sculk.wd.0 board *= sculk.wd.sec.tmp board
execute in minecraft:overworld run kill @e[tag=sculk.warden.p0]
execute in minecraft:overworld positioned -340 -42 200 run summon minecraft:warden ~ ~ ~ {Tags:["sculk.warden","sculk.warden.p0"],PersistenceRequired:1b,DeathLootTable:"minecraft:empty",drop_chances:{mainhand:0f,offhand:0f,head:0f,chest:0f,legs:0f,feet:0f},Brain:{memories:{"minecraft:dig_cooldown":{value:{},ttl:1200L}}}}
execute in minecraft:overworld positioned -340 -42 200 run playsound minecraft:entity.warden.emerge master @a ~ ~ ~ 1 1 1
