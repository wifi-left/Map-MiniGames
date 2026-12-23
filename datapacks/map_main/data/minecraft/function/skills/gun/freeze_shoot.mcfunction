# 技能枪：定身（古老的钟 job:7）发射适配层 -> 函数 API
# 旧版：速度 4 格/tick（引擎 80）、距离 15、阻挡 #minecraft:gunblock、命中钩子 freeze_hit、xp 消耗 20 级
data modify storage gun:api params set value {profile:"line",damage:1,speed:160,distance:15,block_tag:"#minecraft:gunblock",ignore_walls:0b,basic_damage:0b,hit_effect:"none",hit_hook:"minecraft:skills/gun/freeze_hit",damage_type:"minecraft:player_gun",projectile_type:"fireball",bullet_type:0,target_filter:"job_pvp",team_id:0,feedback:0b,scatter_count:1,scatter_angle:0,aoe_radius:4,gun_data:{}}
execute as @s at @s anchored eyes rotated as @s run function gun:api/fire
playsound minecraft:block.piston.contract player @s ~ ~ ~ 1 2 1
xp set @s 20 levels
return 1
