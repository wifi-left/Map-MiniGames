##
## 密室杀手：胡萝卜钓竿右键分发（手枪 / 雷达）
## 主手优先；主手没有杀手物品时副手也能用
##
execute unless score killer.state state matches 2 run return 0
# 主手
execute if items entity @s weapon.mainhand carrot_on_a_stick[custom_data~{killer_item:"gun"}] run function minecraft:killerever/item/gun_use
execute if items entity @s weapon.mainhand carrot_on_a_stick[custom_data~{killer_item:"compass"}] run function minecraft:killerever/item/compass
# 副手（主手两样都没有时才走副手，避免双持时一次点击打两枪）
execute unless items entity @s weapon.mainhand carrot_on_a_stick[custom_data~{killer_item:"gun"}] unless items entity @s weapon.mainhand carrot_on_a_stick[custom_data~{killer_item:"compass"}] if items entity @s weapon.offhand carrot_on_a_stick[custom_data~{killer_item:"gun"}] run function minecraft:killerever/item/gun_use
execute unless items entity @s weapon.mainhand carrot_on_a_stick[custom_data~{killer_item:"gun"}] unless items entity @s weapon.mainhand carrot_on_a_stick[custom_data~{killer_item:"compass"}] if items entity @s weapon.offhand carrot_on_a_stick[custom_data~{killer_item:"compass"}] run function minecraft:killerever/item/compass
