##
## 幽匿潜行：清理上一场残留并初始化本场（静态地图，不做 clone）
##
schedule clear minecraft:sculk/try_reset
function minecraft:sculk/setup
function minecraft:sculk/cleanup/world

# 统计上场玩家；无人则中止
scoreboard players set sculk.pcount board 0
execute as @a[team=sculk,scores={sculk.gems=0..}] run scoreboard players add sculk.pcount board 1
execute if score sculk.pcount board matches ..0 run return run function minecraft:sculk/abort

# 清理玩家残留标签、计分与进度（参与者以 sculk.gems 0.. 标记）
tag @a[team=sculk,scores={sculk.gems=0..}] remove sculk.escaped
tag @a[team=sculk,scores={sculk.gems=0..}] remove sculk.dead
tag @a[team=sculk,scores={sculk.gems=0..}] remove sculk.gem.owner
tag @a[team=sculk,scores={sculk.gems=0..}] remove sculk.rank.cur
tag @a[team=sculk,scores={sculk.gems=0..}] remove sculk.disp.done
tag @a[team=sculk,scores={sculk.gems=0..}] remove sculk.disp.pick
scoreboard players set @a[team=sculk,scores={sculk.gems=0..}] sculk.gems 0
scoreboard players set @a[team=sculk,scores={sculk.gems=0..}] sculk.order 0
scoreboard players reset @a[team=sculk,scores={sculk.gems=0..}] sculk.rank
scoreboard players reset @a[team=sculk,scores={sculk.gems=0..}] sculk.respawn
scoreboard players reset @a[team=sculk,scores={sculk.gems=0..}] sculk.respawn_sec
advancement revoke @a[team=sculk] only sculk/warden_melee
advancement revoke @a[team=sculk] only sculk/warden_sonic
advancement revoke @a[team=sculk] only sculk/mob_hit_heavy
advancement revoke @a[team=sculk] only sculk/mob_hit_light
advancement revoke @a[team=sculk] only sculk/use_fire_charge
clear @a[team=sculk] *[custom_data~{sculk_fire_charge:1b}]
clear @a[team=sculk] *[custom_data~{sculk_weapon:1b}]

# 准备阶段：参与者旁观并在旁观位等待，出生点预设在起点
gamemode spectator @a[team=sculk,scores={sculk.gems=0..}]
execute in minecraft:overworld run spawnpoint @a[team=sculk,scores={sculk.gems=0..}] -400 -47 193 -45 0
execute in minecraft:overworld run tp @a[team=sculk,gamemode=spectator] -359 -30 259 0 0
execute as @a[team=sculk,scores={sculk.gems=0..}] run clear @s
execute as @a[team=sculk,scores={sculk.gems=0..}] run effect clear @s
execute as @a[team=sculk,scores={sculk.gems=0..}] run function player:full_health

# 初始化共享状态
scoreboard players set sculk.escaped_count board 0
scoreboard players set sculk.time board 0
scoreboard players operation sculk.phase board = sculk.cfg.prep_seconds board
scoreboard players set sculk.gem.t board 0
scoreboard players set sculk.mob.t board 0
scoreboard players set sculk.disp.cur board 999999

# 恢复固定点（尖啸体 / 物资箱 / 宝石点）并建立本局实体标记
function minecraft:sculk/shrieker/reset
function minecraft:sculk/chest/reset_all
function minecraft:sculk/gem/reset_points
function minecraft:sculk/chest/reset_points

effect give @a[team=sculk,scores={sculk.gems=0..}] resistance 2 25 true
scoreboard players set sculk.state state 2
title @a[team=sculk] title {bold:true,color:"aqua",text:"幽匿潜行"}
title @a[team=sculk] subtitle [{"score":{"name":"sculk.phase","objective":"board"},"color":"yellow"},{"text":" 秒后开始游戏！","color":"yellow"}]
tellraw @a[team=sculk,scores={sculk.gems=0..}] ["\n ",{bold:true,color:"aqua",text:"幽匿潜行"},"§6：收集 3 颗宝石后回到起点逃离区域！\n"]
