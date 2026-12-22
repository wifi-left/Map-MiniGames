# 调试：发放新增 6 项通用道具（不扣金币）
function minecraft:blaze/item/give/fire_charge
function minecraft:blaze/item/give/ender_pearl
function minecraft:blaze/item/give/slow_trap
function minecraft:blaze/item/give/splash_heal
function minecraft:blaze/item/give/swiftness
function minecraft:blaze/item/give/shield
tellraw @s ["§a[烽火调试] 已发放：火焰弹、末影珍珠、减速陷阱、喷溅治疗药水、迅捷药水、盾牌。"]
