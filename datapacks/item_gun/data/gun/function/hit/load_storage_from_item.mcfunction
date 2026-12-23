# 从枪手主手枪械数据生成共享命中上下文（供无弹体范围伤害等使用）
data modify storage gun:hit params set value {profile:"aoe",damage:4.0d,hit_effect:"none",hit_hook:"",basic_damage:1b,damage_type:"minecraft:player_gun",bullet_type:0,feedback:1b,target_filter:"default",filter_id:0,team_id:0,shooter_id:0,gun_data:{}}
data modify storage gun:hit params.owner set from entity @s UUID
data modify storage gun:hit params.gun_data set from entity @s SelectedItem.components."minecraft:custom_data".gun_data
data modify storage gun:hit params.damage set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.damage
data modify storage gun:hit params.hit_effect set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.hit_effect
data modify storage gun:hit params.hit_hook set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.hit_hook
data modify storage gun:hit params.basic_damage set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.basic_damage
data modify storage gun:hit params.damage_type set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.damage_type
data modify storage gun:hit params.bullet_type set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.bullet_type
data modify storage gun:hit params.profile set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.profile
data modify storage gun:hit params.feedback set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.feedback
data modify storage gun:hit params.target_filter set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.target_filter
data modify storage gun:hit params.filter_id set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.filter_id
data modify storage gun:hit params.team_id set from entity @s SelectedItem.components."minecraft:custom_data".gun_data.team_id
# 向后兼容：旧数据 bullet_type 4 沿用旧麻醉效果
execute unless data entity @s SelectedItem.components."minecraft:custom_data".gun_data.hit_effect if data storage gun:hit params{bullet_type:4} run data modify storage gun:hit params.hit_effect set value "anesthetic"
execute unless data entity @s SelectedItem.components."minecraft:custom_data".gun_data.damage_type if data storage gun:hit params{bullet_type:4} run data modify storage gun:hit params.damage_type set value "minecraft:freeze"
return 1
