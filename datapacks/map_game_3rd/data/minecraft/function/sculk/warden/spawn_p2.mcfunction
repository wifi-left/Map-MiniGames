##
## 幽匿潜行：在检测点 2 上方生成模拟监守者 (-380, -46, 212)
##
scoreboard players set sculk.sh.2 board 0
scoreboard players operation sculk.wd.2 board = sculk.cfg.warden_life board
scoreboard players set sculk.wd.sec.tmp board 20
scoreboard players operation sculk.wd.2 board *= sculk.wd.sec.tmp board
execute in minecraft:overworld run kill @e[tag=sculk.warden.p2]
execute in minecraft:overworld positioned -380 -46 212 run summon minecraft:warden ~ ~ ~ {Tags:["sculk.warden","sculk.warden.p2"],PersistenceRequired:1b,DeathLootTable:"minecraft:empty",drop_chances:{mainhand:0f,offhand:0f,head:0f,chest:0f,legs:0f,feet:0f},Brain:{memories:{"minecraft:dig_cooldown":{value:{},ttl:1200L}}}}
execute in minecraft:overworld positioned -380 -46 212 run playsound minecraft:entity.warden.emerge master @a ~ ~ ~ 1 1 1
