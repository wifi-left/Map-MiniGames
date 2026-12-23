# 补弹完成：按计划扣除背包子弹，并按新余弹恢复枪械普通外观
function gun:reload/read_slot
execute in overworld unless data block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data.is_gun run return run function gun:reload/cancel_missing
# 读取子弹类型
scoreboard players set #gun.reload.btype temp 0
execute in overworld store result score #gun.reload.btype temp run data get block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data.bullet_type
# 扣除子弹（无限弹夹调试跳过扣除，按计划数量直接补满）
execute unless entity @s[tag=gun.debug.infinite] run function gun:reload/clear_bullets
execute if entity @s[tag=gun.debug.infinite] run scoreboard players operation #gun.reload.got temp = @s gun.reload.need
# 新余弹 = 原余弹 + 实际补入，并按容量限幅
scoreboard players operation #gun.reload.new temp = @s gun.reload.ammo
scoreboard players operation #gun.reload.new temp += #gun.reload.got temp
scoreboard players set #gun.reload.cap temp 10
execute in overworld store result score #gun.reload.cap temp run data get block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data.max_stack_size
execute if score #gun.reload.cap temp matches ..0 run scoreboard players set #gun.reload.cap temp 10
execute if score #gun.reload.new temp > #gun.reload.cap temp run scoreboard players operation #gun.reload.new temp = #gun.reload.cap temp
# 恢复普通外观与状态并写回目标槽位
execute in overworld run function gun:reload/restore_normal_block
function gun:reload/write_slot
# 反馈并清理状态
execute if score #gun.reload.got temp matches 1.. run title @s actionbar [{text:"已从背包中填充",color:"gold"},{score:{name:"#gun.reload.got",objective:"temp"},color:"aqua"},{text:"个子弹",color:"gold"}]
execute if score #gun.reload.got temp matches ..0 run title @s actionbar [{text:"无法填充：背包中子弹不足。",color:"red"}]
execute if score #gun.reload.got temp matches 1.. at @s run playsound minecraft:item.armor.equip_generic player @s ~ ~ ~ 1 1.2 1
execute if score #gun.reload.got temp matches ..0 at @s run playsound block.chest.locked player @s ~ ~ ~ 1 2 1
function gun:reload/clear_state
return 1
