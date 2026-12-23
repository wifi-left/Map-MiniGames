# 取消补弹：恢复补弹前余弹与普通外观（不扣除背包子弹）
function gun:reload/read_slot
execute in overworld unless data block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data.is_gun run return run function gun:reload/cancel_missing
scoreboard players operation #gun.reload.new temp = @s gun.reload.ammo
execute in overworld run function gun:reload/restore_normal_block
function gun:reload/write_slot
title @s actionbar [{text:"已取消补弹。",color:"gold"}]
function gun:reload/clear_state
return 1
