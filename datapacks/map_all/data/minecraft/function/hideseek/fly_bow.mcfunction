# 躲猫猫：魔法箭 —— 改用枪械引擎瞬时行为档 + 无视墙体
# 原行为：从眼睛高度沿视线 8 格（16 个 0.5 格步），命中伪装者造成 7 点 player_gun 伤害
# 目标筛选档 hide_ani（hide.play.ani）；命中表现由命中钩子还原
data modify storage gun:api params set value {profile:"instant",damage:7,speed:160,distance:8,block_tag:"#minecraft:gunblock",ignore_walls:1b,basic_damage:0b,hit_effect:"none",hit_hook:"minecraft:hideseek/ab/magic_arrow_hit",damage_type:"minecraft:player_gun",projectile_type:"fireball",bullet_type:0,target_filter:"hide_ani",team_id:0,feedback:0b,scatter_count:1,scatter_angle:0,aoe_radius:4,gun_data:{}}
playsound minecraft:block.piston.contract player @s ~ ~ ~ 1 2 1
execute as @s at @s anchored eyes rotated as @s run function gun:api/fire
return 1
