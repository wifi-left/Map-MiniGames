# 开始补弹：执行者=玩家，主手为枪械物品
execute in overworld run item replace block 0 -64 0 container.0 from entity @s weapon.mainhand
execute in overworld unless data block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data.is_gun run return fail
# 记录目标槽位（切槽/移动不中断补弹）
execute store result score @s gun.reload.slot run data get entity @s SelectedItemSlot
# 容量（默认 10）
scoreboard players set #gun.reload.cap temp 10
execute in overworld store result score #gun.reload.cap temp run data get block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data.max_stack_size
execute if score #gun.reload.cap temp matches ..0 run scoreboard players set #gun.reload.cap temp 10
# 当前余弹（status=no_bullet 视为 0）
execute in overworld store result score #gun.reload.ammo temp run data get block 0 -64 0 Items[{Slot:0b}].count
execute in overworld if data block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data{status:"no_bullet"} run scoreboard players set #gun.reload.ammo temp 0
# 缺额
scoreboard players operation #gun.reload.need temp = #gun.reload.cap temp
scoreboard players operation #gun.reload.need temp -= #gun.reload.ammo temp
execute if score #gun.reload.need temp matches ..0 run return run function gun:reload/msg_full
# 清点匹配类型子弹（不提前消耗；无限弹夹调试跳过）
execute unless entity @s[tag=gun.debug.infinite] run function gun:reload/count_bullets
execute if entity @s[tag=gun.debug.infinite] run scoreboard players operation #gun.reload.avail temp = #gun.reload.need temp
# 可补数量 = min(缺额, 背包可用)，至少 1 发才生效
scoreboard players operation #gun.reload.fill temp = #gun.reload.avail temp
execute if score #gun.reload.fill temp > #gun.reload.need temp run scoreboard players operation #gun.reload.fill temp = #gun.reload.need temp
execute if score #gun.reload.fill temp matches ..0 run return run function gun:reload/msg_empty
# 补弹耗时（gun_data.cooldown，单位 tick，默认 20）
scoreboard players set #gun.reload.time temp 20
execute in overworld store result score #gun.reload.time temp run data get block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data.cooldown
execute if score #gun.reload.time temp matches ..0 run scoreboard players set #gun.reload.time temp 20
# 将补弹状态写入玩家计分板与标签（含目标槽位、剩余 tick、原余弹、计划数量）
scoreboard players operation @s gun.reload.ammo = #gun.reload.ammo temp
scoreboard players operation @s gun.reload.need = #gun.reload.fill temp
scoreboard players operation @s gun.reload.total = #gun.reload.time temp
scoreboard players operation @s gun.reload.left = #gun.reload.time temp
tag @s add gun.reloading
# 暂存并移除 use_cooldown，避免补弹期间尝试开火被冷却阻挡而得不到提示
execute in overworld run function gun:reload/stash_use_cooldown
# 转为进度显示外观并写回目标槽位
execute in overworld run function gun:reload/apply_progress
function gun:reload/write_slot
return 1
