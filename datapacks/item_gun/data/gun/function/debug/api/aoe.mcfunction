# 调试：函数 API 无弹体范围伤害（半径 5）
data modify storage gun:api params set value {profile:"aoe",damage:6,speed:160,distance:16,block_tag:"#minecraft:gunblock",ignore_walls:0b,basic_damage:1b,hit_effect:"none",hit_hook:"",damage_type:"minecraft:player_gun",projectile_type:"fireball",bullet_type:0,target_filter:"default",team_id:0,feedback:1b,scatter_count:1,scatter_angle:0,aoe_radius:5}
execute as @s at @s run function gun:api/fire
tellraw @s [{text:"函数 API：范围伤害已结算",color:"green"}]
return 1
