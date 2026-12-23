# 最后一发射出后：把复制物品置为空弹夹占位（count=1,status=no_bullet）写回，抵消原版消耗
execute in overworld run data modify block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data.status set value "no_bullet"
execute in overworld run data modify block 0 -64 0 Items[{Slot:0b}].count set value 1
execute in overworld run item replace entity @s weapon.mainhand from block 0 -64 0 container.0
# 空仓且背包有匹配子弹时自动开始补弹
execute unless entity @s[tag=gun.debug.infinite] run function gun:reload/start
return 1
