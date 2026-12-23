# 自定义魔法棒（gun:"custom"）：直线弹，damage/distance/speed 读物品，命中钩子 custom
data modify storage gun:api params set value {profile:"line",damage:30,speed:160,distance:15,block_tag:"#minecraft:gunblock",ignore_walls:0b,basic_damage:0b,hit_effect:"none",hit_hook:"minecraft:zombieever/wand/hook/custom",damage_type:"minecraft:player_gun",projectile_type:"fireball",bullet_type:0,target_filter:"pve_zombie",team_id:0,feedback:0b,scatter_count:1,scatter_angle:0,aoe_radius:4,gun_data:{}}
function zombieever/wand/set_speed
function zombieever/wand/set_distance
function zombieever/wand/set_damage
execute as @s at @s anchored eyes rotated as @s run function gun:api/fire
function zombieever/wand/after_shoot
return 1
