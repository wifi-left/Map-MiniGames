# 调试：函数 API 穿透弹（命中多目标）
data modify storage gun:api params set value {profile:"pierce",damage:3,speed:160,distance:24,block_tag:"#minecraft:gunblock",ignore_walls:0b,basic_damage:1b,hit_effect:"none",hit_hook:"",damage_type:"minecraft:player_gun",projectile_type:"fireball",bullet_type:0,target_filter:"default",team_id:0,feedback:1b,scatter_count:1,scatter_angle:0,aoe_radius:4}
execute as @s at @s anchored eyes rotated as @s run function gun:api/fire
tellraw @s [{text:"函数 API：穿透弹已发射",color:"green"}]
return 1
