# 潜影贝枪（gun:6）：抛射物潜影贝子弹（等价旧 6/shoot）
data modify storage gun:api params set value {profile:"projectile",damage:4,speed:160,distance:16,block_tag:"#minecraft:gunblock",ignore_walls:0b,basic_damage:1b,hit_effect:"none",hit_hook:"",damage_type:"minecraft:player_gun",projectile_type:"shulker",bullet_type:0,target_filter:"default",team_id:0,feedback:1b,scatter_count:1,scatter_angle:0,aoe_radius:4,gun_data:{}}
execute as @s at @s anchored eyes rotated as @s run function gun:api/fire
function zombieever/wand/after_shoot
return 1
