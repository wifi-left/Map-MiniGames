# 函数 API：从 storage gun:shot params 复制弹丸参数（缺失字段保留 marker 默认值）
data modify entity @e[tag=gun.new,type=marker,limit=1] data.gun_data set from storage gun:shot params.gun_data
data modify entity @e[tag=gun.new,type=marker,limit=1] data.damage set from storage gun:shot params.damage
data modify entity @e[tag=gun.new,type=marker,limit=1] data.speed set from storage gun:shot params.speed
data modify entity @e[tag=gun.new,type=marker,limit=1] data.profile set from storage gun:shot params.profile
data modify entity @e[tag=gun.new,type=marker,limit=1] data.block_tag set from storage gun:shot params.block_tag
data modify entity @e[tag=gun.new,type=marker,limit=1] data.ignore_walls set from storage gun:shot params.ignore_walls
data modify entity @e[tag=gun.new,type=marker,limit=1] data.basic_damage set from storage gun:shot params.basic_damage
data modify entity @e[tag=gun.new,type=marker,limit=1] data.hit_effect set from storage gun:shot params.hit_effect
data modify entity @e[tag=gun.new,type=marker,limit=1] data.hit_hook set from storage gun:shot params.hit_hook
data modify entity @e[tag=gun.new,type=marker,limit=1] data.damage_type set from storage gun:shot params.damage_type
data modify entity @e[tag=gun.new,type=marker,limit=1] data.projectile_type set from storage gun:shot params.projectile_type
data modify entity @e[tag=gun.new,type=marker,limit=1] data.bullet_type set from storage gun:shot params.bullet_type
data modify entity @e[tag=gun.new,type=marker,limit=1] data.feedback set from storage gun:shot params.feedback
data modify entity @e[tag=gun.new,type=marker,limit=1] data.target_filter set from storage gun:shot params.target_filter
data modify entity @e[tag=gun.new,type=marker,limit=1] data.filter_id set from storage gun:shot params.filter_id
data modify entity @e[tag=gun.new,type=marker,limit=1] data.team_id set from storage gun:shot params.team_id
return 1
