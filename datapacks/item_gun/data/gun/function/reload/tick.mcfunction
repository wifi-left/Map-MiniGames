# 每 tick 只对正在补弹的玩家推进（执行者=玩家，带 gun.reloading 标签）
function gun:reload/read_slot
execute in overworld unless data block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data.is_gun run return run function gun:reload/cancel_missing
scoreboard players remove @s gun.reload.left 1
execute if score @s gun.reload.left matches ..0 run return run function gun:reload/finish
execute in overworld run function gun:reload/apply_progress
function gun:reload/write_slot
return 1
