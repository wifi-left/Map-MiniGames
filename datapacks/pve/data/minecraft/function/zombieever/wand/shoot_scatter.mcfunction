# 霰弹枪（gun:7）：散射 3 发 / ±20 度（angle 40），伤害 3，距离 30，速度读物品，命中钩子 basic
data modify storage gun:api params set value {profile:"scatter",damage:3,speed:160,distance:30,block_tag:"#minecraft:gunblock",ignore_walls:0b,basic_damage:0b,hit_effect:"none",hit_hook:"minecraft:zombieever/wand/hook/basic",damage_type:"minecraft:player_gun",projectile_type:"fireball",bullet_type:0,target_filter:"pve_zombie",team_id:0,feedback:0b,scatter_count:3,scatter_angle:40,aoe_radius:4,gun_data:{}}
function zombieever/wand/set_speed
execute as @s at @s anchored eyes rotated as @s run function gun:api/fire
function zombieever/wand/after_shoot
return 1
