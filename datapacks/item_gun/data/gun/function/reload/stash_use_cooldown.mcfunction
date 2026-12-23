# 执行环境：overworld；暂存 use_cooldown 到 gun_data._use_cooldown 临时字段并移除组件
data modify block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data._use_cooldown set from block 0 -64 0 Items[{Slot:0b}].components."minecraft:use_cooldown"
data remove block 0 -64 0 Items[{Slot:0b}].components."minecraft:use_cooldown"
return 1
