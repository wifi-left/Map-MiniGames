# 召唤并初始化单枚弹丸 marker；执行者=枪手，调用方需已设置执行位置/朝向
# 不清除 gun.new 标签，由调用方按需清理
scoreboard players add #gun.next gun.id 1
summon marker ^ ^ ^0.2 {Tags:["gun.projectile","gun.new"],data:{profile:"line",damage:4.0d,speed:160,left:32,block_tag:"#minecraft:gunblock",ignore_walls:0b,basic_damage:1b,hit_effect:"none",hit_hook:"",damage_type:"minecraft:player_gun",projectile_type:"fireball",bullet_type:0,team_slot:0,acc:0,feedback:1b,target_filter:"default",filter_id:0,team_id:0,shooter_id:0,gun_data:{}}}
execute as @e[tag=gun.new,type=marker,limit=1] run rotate @s ~ ~

# 拷贝枪手 UUID 与来源参数（缺失字段保留 marker 默认值）
data modify entity @e[tag=gun.new,type=marker,limit=1] data.owner set from entity @s UUID
execute unless data storage gun:shot {source:"api"} run function gun:fire/spawn_pellet_item
execute if data storage gun:shot {source:"api"} run function gun:fire/spawn_pellet_api


# 最大距离（格）转为半格步数 *2，默认 16 格
scoreboard players set #gun.dist temp 16
execute unless data storage gun:shot {source:"api"} store result score #gun.dist temp run data get entity @s SelectedItem.components."minecraft:custom_data".gun_data.distance
execute if data storage gun:shot {source:"api"} store result score #gun.dist temp run data get storage gun:shot params.distance
execute if score #gun.dist temp matches ..0 run scoreboard players set #gun.dist temp 16
scoreboard players set #gun.left temp 0
scoreboard players operation #gun.left temp = #gun.dist temp
scoreboard players operation #gun.left temp += #gun.dist temp
execute store result entity @e[tag=gun.new,type=marker,limit=1] data.left int 1 run scoreboard players get #gun.left temp

# 枪手归属编号（park.uuid，供命中钩子定位枪手；无则 0）
scoreboard players set #gun.sid temp 0
execute store result score #gun.sid temp run scoreboard players get @s park.uuid
execute store result entity @e[tag=gun.new,type=marker,limit=1] data.shooter_id int 1 run scoreboard players get #gun.sid temp

# 弹丸编号（用于穿透去重）与枪手 UUID 计分项（用于排除自身）
scoreboard players operation @e[tag=gun.new,type=marker,limit=1] gun.id = #gun.next gun.id
execute store result score @e[tag=gun.new,type=marker,limit=1] gun.owner0 run data get entity @s UUID[0]
execute store result score @e[tag=gun.new,type=marker,limit=1] gun.owner1 run data get entity @s UUID[1]
execute store result score @e[tag=gun.new,type=marker,limit=1] gun.owner2 run data get entity @s UUID[2]
execute store result score @e[tag=gun.new,type=marker,limit=1] gun.owner3 run data get entity @s UUID[3]

# 队伍标记槽位（用于排除同队目标；无队伍时为 0）
function gun:fire/team_alloc
execute store result entity @e[tag=gun.new,type=marker,limit=1] data.team_slot int 1 run scoreboard players get #alloc gun.slot
scoreboard players operation #gun.slot temp = #alloc gun.slot
function gun:util/acquire_slot
return 1
