# 物品入口：把主手 gun_data 与旧字段复制到 marker（保持 01–05 行为不变）
data modify entity @e[tag=gun.new,type=marker,limit=1] data.gun_data set from entity @s SelectedItem.components."minecraft:custom_data".gun_data
data modify entity @e[tag=gun.new,type=marker,limit=1] data.damage set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.damage
data modify entity @e[tag=gun.new,type=marker,limit=1] data.speed set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.speed
data modify entity @e[tag=gun.new,type=marker,limit=1] data.profile set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.profile
data modify entity @e[tag=gun.new,type=marker,limit=1] data.block_tag set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.block_tag
data modify entity @e[tag=gun.new,type=marker,limit=1] data.ignore_walls set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.ignore_walls
data modify entity @e[tag=gun.new,type=marker,limit=1] data.basic_damage set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.basic_damage
data modify entity @e[tag=gun.new,type=marker,limit=1] data.hit_effect set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.hit_effect
data modify entity @e[tag=gun.new,type=marker,limit=1] data.hit_hook set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.hit_hook
data modify entity @e[tag=gun.new,type=marker,limit=1] data.damage_type set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.damage_type
data modify entity @e[tag=gun.new,type=marker,limit=1] data.projectile_type set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.projectile_type
data modify entity @e[tag=gun.new,type=marker,limit=1] data.bullet_type set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.bullet_type
data modify entity @e[tag=gun.new,type=marker,limit=1] data.feedback set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.feedback
data modify entity @e[tag=gun.new,type=marker,limit=1] data.target_filter set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.target_filter
data modify entity @e[tag=gun.new,type=marker,limit=1] data.filter_id set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.filter_id
data modify entity @e[tag=gun.new,type=marker,limit=1] data.team_id set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.team_id
# 向后兼容：旧数据未写 hit_effect/damage_type 时，bullet_type 4（麻醉剂）沿用旧麻醉效果
execute unless data entity @s SelectedItem.components."minecraft:custom_data".gun_data.hit_effect if data entity @e[tag=gun.new,type=marker,limit=1] {data:{bullet_type:4}} run data modify entity @e[tag=gun.new,type=marker,limit=1] data.hit_effect set value "anesthetic"
execute unless data entity @s SelectedItem.components."minecraft:custom_data".gun_data.damage_type if data entity @e[tag=gun.new,type=marker,limit=1] {data:{bullet_type:4}} run data modify entity @e[tag=gun.new,type=marker,limit=1] data.damage_type set value "minecraft:freeze"
return 1
