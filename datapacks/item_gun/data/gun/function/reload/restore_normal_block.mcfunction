# 执行环境：overworld；按 #gun.reload.new 恢复枪械普通外观、状态与数量
# 清除进度条组件，恢复隐藏耐久条
data remove block 0 -64 0 Items[{Slot:0b}].components."minecraft:damage"
data remove block 0 -64 0 Items[{Slot:0b}].components."minecraft:max_damage"
data modify block 0 -64 0 Items[{Slot:0b}].components."!minecraft:damage" set value {}
data modify block 0 -64 0 Items[{Slot:0b}].components."!minecraft:max_damage" set value {}
# 恢复 max_stack_size
data remove block 0 -64 0 Items[{Slot:0b}].components."!minecraft:max_stack_size"
data remove block 0 -64 0 Items[{Slot:0b}].components."minecraft:max_stack_size"
data modify block 0 -64 0 Items[{Slot:0b}].components."minecraft:max_stack_size" set value 10
data modify block 0 -64 0 Items[{Slot:0b}].components."minecraft:max_stack_size" set from block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data.max_stack_size
# 恢复 consumable（全自动枪械保持超长消耗时间，走 using_item 通道；半自动恢复短消耗走 consume_item）
data remove block 0 -64 0 Items[{Slot:0b}].components."!minecraft:consumable"
data modify block 0 -64 0 Items[{Slot:0b}].components."minecraft:consumable" set value {sound:"minecraft:item.brush.brushing.gravel",has_consume_particles:false,animation:"spear",consume_seconds:0.1,on_consume_effects:[]}
execute if data block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data{fire_mode:"auto"} run data modify block 0 -64 0 Items[{Slot:0b}].components."minecraft:consumable".consume_seconds set value 3600.0
execute unless data block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data{fire_mode:"auto"} run data modify block 0 -64 0 Items[{Slot:0b}].components."minecraft:consumable".consume_seconds set from block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data.cooldown_shoot
# 恢复 unbreakable
data remove block 0 -64 0 Items[{Slot:0b}].components."!minecraft:unbreakable"
data modify block 0 -64 0 Items[{Slot:0b}].components."minecraft:unbreakable" set value {}
# 恢复 use_cooldown（若补弹开始时曾暂存）
execute if data block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data._use_cooldown run data modify block 0 -64 0 Items[{Slot:0b}].components."minecraft:use_cooldown" set from block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data._use_cooldown
data remove block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data._use_cooldown
# 状态与数量
execute if score #gun.reload.new temp matches 1.. run data modify block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data.status set value "ok"
execute if score #gun.reload.new temp matches 1.. store result block 0 -64 0 Items[{Slot:0b}].count int 1 run scoreboard players get #gun.reload.new temp
execute if score #gun.reload.new temp matches ..0 run data modify block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data.status set value "no_bullet"
execute if score #gun.reload.new temp matches ..0 run data modify block 0 -64 0 Items[{Slot:0b}].count set value 1
return 1
