# 半自动右键开火（consume_item 触发时原物品仍在主手，随后原版会消耗 1 个）
# 复制到跨维度临时容器，便于拒绝开火/最后一发/无限弹夹时写回抵消原版消耗
execute in overworld run item replace block 0 -64 0 container.0 from entity @s weapon.mainhand

# 非枪械直接返回
execute in overworld unless data block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data.is_gun run return fail

# 补弹期间禁止开火：写回原物品并提示（不打断补弹）
execute if entity @s[tag=gun.reloading] run return run function gun:fire/refuse_reloading

# 空弹夹：写回并提示
execute in overworld if data block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data{status:"no_bullet"} run return run function gun:fire/refuse_empty

# 全自动枪械走 using_item 通道；若意外走 consume_item，先还原再手动扣弹
execute in overworld if data block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data{fire_mode:"auto"} run return run function gun:fire/consume_auto_redirect

# 当前余弹（物品堆叠数）
execute in overworld store result score #gun.ammo temp run data get block 0 -64 0 Items[{Slot:0b}].count

# 按行为档发射
function gun:fire/launch
execute at @s run playsound minecraft:block.piston.contract player @s ~ ~ ~ 1 2 1

# 无限弹夹调试：写回原物品抵消消耗
execute if entity @s[tag=gun.debug.infinite] run return run function gun:fire/restore_original

# 最后一发：写回空弹夹占位物品并尝试自动补弹
execute if score #gun.ammo temp matches ..1 run return run function gun:fire/last_bullet
return 1
