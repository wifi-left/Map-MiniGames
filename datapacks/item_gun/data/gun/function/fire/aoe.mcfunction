# 无弹体范围伤害档：不生成弹丸，直接对范围内目标走通用过滤与命中结算
execute at @s run function gun:fire/team_alloc
scoreboard players operation #gun.slot temp = #alloc gun.slot
function gun:util/acquire_slot

# 过滤参数缓存（枪手 UUID / 弹丸编号 0 表示不做穿透去重）
execute store result score #gun.o0 temp run data get entity @s UUID[0]
execute store result score #gun.o1 temp run data get entity @s UUID[1]
execute store result score #gun.o2 temp run data get entity @s UUID[2]
execute store result score #gun.o3 temp run data get entity @s UUID[3]
scoreboard players set #gun.id temp 0

# 共享命中上下文（物品入口读主手物品，函数 API 读 storage gun:shot params）
execute unless data storage gun:shot {source:"api"} run function gun:hit/load_storage_from_item
execute if data storage gun:shot {source:"api"} run function gun:hit/load_storage_from_params

# 目标过滤档（0=默认；1=pve_zombie；2=boat；3=hide_ani；4=job_pvp）与枪手队伍编号
scoreboard players set #gun.filter temp 0
execute store result score #gun.filter temp run data get storage gun:hit params.filter_id
scoreboard players set #gun.team temp 0
execute store result score #gun.team temp run data get storage gun:hit params.team_id

# 范围（默认 4 格）与位置按 100 倍整数缓存
scoreboard players set #gun.radius temp 4
execute unless data storage gun:shot {source:"api"} store result score #gun.radius temp run data get entity @s SelectedItem.components."minecraft:custom_data".gun_data.aoe_radius
execute if data storage gun:shot {source:"api"} store result score #gun.radius temp run data get storage gun:shot params.aoe_radius
execute if score #gun.radius temp matches ..0 run scoreboard players set #gun.radius temp 4
execute store result score #gun.ax temp run data get entity @s Pos[0] 100
execute store result score #gun.ay temp run data get entity @s Pos[1] 100
execute store result score #gun.az temp run data get entity @s Pos[2] 100
scoreboard players set #gun.c100 temp 100
scoreboard players operation #gun.radius temp *= #gun.c100 temp
scoreboard players operation #gun.r2 temp = #gun.radius temp
scoreboard players operation #gun.r2 temp *= #gun.radius temp

# 本地 AABB 粗筛（最大半径 32 格），再按实际半径精确过滤
execute if score #gun.filter temp matches 1 at @s positioned ~-32 ~-32 ~-32 run tag @e[tag=pve.zombie,dx=64,dy=64,dz=64,tag=!gun.cand,tag=!gun.immune,tag=!gun.ignore,tag=!pve.gunfree] add gun.cand
execute if score #gun.filter temp matches 2 at @s positioned ~-32 ~-32 ~-32 run tag @e[type=#boat,tag=btw.boat,dx=64,dy=64,dz=64,tag=!gun.cand] add gun.cand
execute if score #gun.filter temp matches 3 at @s positioned ~-32 ~-32 ~-32 run tag @a[team=hide.play.ani,dx=64,dy=64,dz=64,tag=!gun.cand] add gun.cand
execute if score #gun.filter temp matches 4 at @s positioned ~-32 ~-32 ~-32 run tag @a[team=job_pvp,dx=64,dy=64,dz=64,tag=!gun.cand] add gun.cand
execute if score #gun.filter temp matches 0 at @s positioned ~-32 ~-32 ~-32 run tag @e[type=#gun:mobs_and_player,dx=64,dy=64,dz=64,tag=!gun.cand,tag=!gun.immune,tag=!gun.ignore,tag=!pve.gunfree] add gun.cand
execute as @e[tag=gun.cand] run function gun:hit/filter
tag @e[tag=gun.cand] remove gun.cand
execute as @e[tag=gun.ok] run function gun:aoe/check_range

# 命中结算（共用引擎目标过滤/伤害/效果/钩子）
execute as @e[tag=gun.ok] at @s run function gun:hit/apply
tag @e[tag=gun.ok] remove gun.ok

# 释放临时占用的队伍槽位
function gun:util/release_slot
scoreboard players set #gun.slot temp 0
return 1
