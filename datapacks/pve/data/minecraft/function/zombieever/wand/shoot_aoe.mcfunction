# AOE 魔法棒（gun:"aoe"）：无弹体范围伤害，半径 10，伤害 10，命中钩子 aoe
data modify storage gun:api params set value {profile:"aoe",damage:10,speed:160,distance:16,block_tag:"#minecraft:gunblock",ignore_walls:0b,basic_damage:0b,hit_effect:"none",hit_hook:"minecraft:zombieever/wand/hook/aoe",damage_type:"minecraft:player_gun",projectile_type:"fireball",bullet_type:0,target_filter:"pve_zombie",team_id:0,feedback:0b,scatter_count:1,scatter_angle:0,aoe_radius:10,gun_data:{}}
execute as @s at @s run function gun:api/fire
function zombieever/wand/after_shoot
return 1
