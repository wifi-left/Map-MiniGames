## 雷神技能：雷弹（枪械 API 弹道）
data modify storage gun:api params set value {profile:"line",damage:0.0d,speed:320,distance:32,block_tag:"#minecraft:gunblock",ignore_walls:0b,basic_damage:0b,hit_effect:"none",hit_hook:"minecraft:job_pvp/jobs/thunder_hit",damage_type:"minecraft:player_gun",projectile_type:"fireball",bullet_type:0,target_filter:"job_pvp",team_id:0,feedback:0b,scatter_count:1,scatter_angle:0,aoe_radius:4,gun_data:{}}
execute as @s at @s anchored eyes rotated as @s run function gun:api/fire
playsound entity.lightning_bolt.thunder player @s ~ ~ ~ 1 1.5 1
particle minecraft:electric_spark ~ ~1 ~ 0.3 0.3 0.3 0.05 20 normal @a
