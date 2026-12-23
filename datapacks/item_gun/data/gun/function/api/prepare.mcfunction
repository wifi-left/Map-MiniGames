# 生成默认发射参数并合并调用方参数到 storage gun:shot params
data modify storage gun:shot source set value "api"
data modify storage gun:shot params set value {profile:"line",damage:4.0d,speed:320,distance:16,block_tag:"#minecraft:gunblock",ignore_walls:0b,basic_damage:1b,hit_effect:"none",hit_hook:"",damage_type:"minecraft:player_gun",bullet_type:0,projectile_type:"fireball",scatter_count:1,scatter_angle:0,aoe_radius:4,feedback:1b,target_filter:"default",filter_id:0,team_id:0,shooter_id:0,gun_data:{}}
data modify storage gun:shot params merge from storage gun:api params

# target_filter 字符串转过滤档编号（0=默认；1=pve_zombie；2=boat；3=hide_ani；4=job_pvp；5=pve_zombie_wide）
data modify storage gun:shot params.filter_id set value 0
execute if data storage gun:shot params{target_filter:"pve_zombie"} run data modify storage gun:shot params.filter_id set value 1
execute if data storage gun:shot params{target_filter:"boat"} run data modify storage gun:shot params.filter_id set value 2
execute if data storage gun:shot params{target_filter:"hide_ani"} run data modify storage gun:shot params.filter_id set value 3
execute if data storage gun:shot params{target_filter:"job_pvp"} run data modify storage gun:shot params.filter_id set value 4
execute if data storage gun:shot params{target_filter:"pve_zombie_wide"} run data modify storage gun:shot params.filter_id set value 5

# 枪手归属编号（park.uuid，供命中钩子定位枪手；无则 0）
scoreboard players set #gun.sid temp 0
execute store result score #gun.sid temp run scoreboard players get @s park.uuid
execute store result storage gun:shot params.shooter_id int 1 run scoreboard players get #gun.sid temp
return 1
