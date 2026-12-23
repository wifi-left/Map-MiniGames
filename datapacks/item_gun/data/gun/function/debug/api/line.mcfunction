# 调试：函数 API 直线弹（默认目标过滤，速度 16 格/秒，距离 24 格）
data modify storage gun:api params set value {profile:"line",damage:4,speed:160,distance:24,block_tag:"#minecraft:gunblock",ignore_walls:0b,basic_damage:1b,hit_effect:"none",hit_hook:"",damage_type:"minecraft:player_gun",projectile_type:"fireball",bullet_type:0,target_filter:"default",team_id:0,feedback:1b,scatter_count:1,scatter_angle:0,aoe_radius:4}
execute as @s at @s anchored eyes rotated as @s run function gun:api/fire
tellraw @s [{text:"函数 API：直线弹已发射（返回见命令返回值）",color:"green"}]
return 1
