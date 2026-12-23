# 执行环境：overworld；把枪械转为耐久进度条外观（单件 + damage/max_damage），保留 consumable 以便右键能触发补弹中提示
data remove block 0 -64 0 Items[{Slot:0b}].components."minecraft:unbreakable"
data modify block 0 -64 0 Items[{Slot:0b}].components."!minecraft:unbreakable" set value {}
data remove block 0 -64 0 Items[{Slot:0b}].components."!minecraft:damage"
data remove block 0 -64 0 Items[{Slot:0b}].components."!minecraft:max_damage"
data remove block 0 -64 0 Items[{Slot:0b}].components."minecraft:max_stack_size"
data modify block 0 -64 0 Items[{Slot:0b}].components."!minecraft:max_stack_size" set value {}
data modify block 0 -64 0 Items[{Slot:0b}].count set value 1
execute store result block 0 -64 0 Items[{Slot:0b}].components."minecraft:damage" int 1 run scoreboard players get @s gun.reload.left
execute store result block 0 -64 0 Items[{Slot:0b}].components."minecraft:max_damage" int 1 run scoreboard players get @s gun.reload.total
return 1
