# 火焰弹魔法棒（gun:4）：抛射物火球（等价旧 4/shoot）
data modify storage gun:api params set value {profile:"projectile",damage:4,speed:160,distance:16,block_tag:"#minecraft:gunblock",ignore_walls:0b,basic_damage:1b,hit_effect:"none",hit_hook:"",damage_type:"minecraft:player_gun",projectile_type:"fireball",bullet_type:0,target_filter:"default",team_id:0,feedback:1b,scatter_count:1,scatter_angle:0,aoe_radius:4,gun_data:{}}
execute as @s at @s anchored eyes rotated as @s run function gun:api/fire
function zombieever/wand/after_shoot
return 1
