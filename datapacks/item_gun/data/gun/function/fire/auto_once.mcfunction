# 全自动单发：手动扣减堆叠数量并写回（自动枪械 consumable 为超长耗时，不依赖原版消耗）
execute in overworld run item replace block 0 -64 0 container.0 from entity @s weapon.mainhand
execute in overworld unless data block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data.is_gun run return fail

# 空弹夹提示（节流）
execute in overworld if data block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data{status:"no_bullet"} run return run function gun:fire/auto_empty

# 当前余弹
execute in overworld store result score #gun.ammo temp run data get block 0 -64 0 Items[{Slot:0b}].count

# 发射并记录下一次开火 tick
function gun:fire/launch
execute at @s run playsound minecraft:block.piston.contract player @s ~ ~ ~ 1 2 1
function gun:fire/set_cooldown

# 无限弹夹调试
execute if entity @s[tag=gun.debug.infinite] run return run function gun:fire/restore_original

# 最后一发
execute if score #gun.ammo temp matches ..1 run return run function gun:fire/last_bullet

# 扣减 1 发并写回主手
scoreboard players remove #gun.ammo temp 1
execute in overworld store result block 0 -64 0 Items[{Slot:0b}].count int 1 run scoreboard players get #gun.ammo temp
execute in overworld run item replace entity @s weapon.mainhand from block 0 -64 0 container.0
return 1
