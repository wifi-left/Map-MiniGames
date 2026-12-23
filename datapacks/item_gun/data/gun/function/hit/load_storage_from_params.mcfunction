# 从函数 API 共享发射参数生成共享命中上下文（供无弹体范围伤害等使用）
data modify storage gun:hit params set value {profile:"aoe",damage:4.0d,hit_effect:"none",hit_hook:"",basic_damage:1b,damage_type:"minecraft:player_gun",bullet_type:0,feedback:1b,target_filter:"default",filter_id:0,team_id:0,shooter_id:0,gun_data:{}}
data modify storage gun:hit params.owner set from entity @s UUID
data modify storage gun:hit params.gun_data set from storage gun:shot params.gun_data
data modify storage gun:hit params.damage set from storage gun:shot params.damage
data modify storage gun:hit params.hit_effect set from storage gun:shot params.hit_effect
data modify storage gun:hit params.hit_hook set from storage gun:shot params.hit_hook
data modify storage gun:hit params.basic_damage set from storage gun:shot params.basic_damage
data modify storage gun:hit params.damage_type set from storage gun:shot params.damage_type
data modify storage gun:hit params.bullet_type set from storage gun:shot params.bullet_type
data modify storage gun:hit params.profile set from storage gun:shot params.profile
data modify storage gun:hit params.feedback set from storage gun:shot params.feedback
data modify storage gun:hit params.target_filter set from storage gun:shot params.target_filter
data modify storage gun:hit params.filter_id set from storage gun:shot params.filter_id
data modify storage gun:hit params.team_id set from storage gun:shot params.team_id
data modify storage gun:hit params.shooter_id set from storage gun:shot params.shooter_id
return 1
