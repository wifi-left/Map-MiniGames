##
## 幽匿潜行：清理上一场残留并初始化本场（静态地图，不做 clone）
##
schedule clear minecraft:sculk/try_reset
function minecraft:sculk/setup
function minecraft:sculk/cleanup/world

# 统计上场玩家；无人则中止
scoreboard players set sculk.pcount board 0
execute as @a[tag=sculk.play] run scoreboard players add sculk.pcount board 1
execute if score sculk.pcount board matches ..0 run return run function minecraft:sculk/abort

# 清理玩家残留标签、计分与进度（保留 start 打上的 sculk.play）
tag @a[tag=sculk.play] remove sculk.escaped
tag @a[tag=sculk.play] remove sculk.dead
tag @a[tag=sculk.play] remove sculk.gem.owner
tag @a[tag=sculk.play] remove sculk.rank.cur
tag @a[tag=sculk.play] remove sculk.disp.done
tag @a[tag=sculk.play] remove sculk.disp.pick
scoreboard players set @a[tag=sculk.play] sculk.gems 0
scoreboard players set @a[tag=sculk.play] sculk.order 0
scoreboard players reset @a[tag=sculk.play] sculk.rank
scoreboard players reset @a[tag=sculk.play] sculk.respawn
scoreboard players reset @a[tag=sculk.play] sculk.respawn_sec
advancement revoke @a only sculk/warden_melee
advancement revoke @a only sculk/warden_sonic
advancement revoke @a only sculk/mob_hit_heavy
advancement revoke @a only sculk/mob_hit_light
advancement revoke @a only sculk/use_fire_charge
clear @a *[custom_data~{sculk_fire_charge:1b}]
clear @a *[custom_data~{sculk_weapon:1b}]

# 准备阶段：参与者旁观并在旁观位等待，出生点预设在起点
gamemode spectator @a[tag=sculk.play]
execute in minecraft:overworld run spawnpoint @a[tag=sculk.play] -400 -47 193 -45 0
execute in minecraft:overworld run tp @a[team=sculk,gamemode=spectator] -359 -30 259 0 0
execute as @a[tag=sculk.play] run clear @s
execute as @a[tag=sculk.play] run effect clear @s
execute as @a[tag=sculk.play] run function player:full_health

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

effect give @a[tag=sculk.play] resistance 2 25 true
scoreboard players set sculk.state state 2
title @a[team=sculk] title {bold:true,color:"aqua",text:"幽匿潜行"}
title @a[team=sculk] subtitle [{"score":{"name":"sculk.phase","objective":"board"},"color":"yellow"},{"text":" 秒后开始游戏！","color":"yellow"}]
tellraw @a[tag=sculk.play] ["\n ",{bold:true,color:"aqua",text:"幽匿潜行"},"§6：收集 3 颗宝石后回到起点逃离区域！\n"]
