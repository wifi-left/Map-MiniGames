##
## 碑谷：飞行背包每秒逻辑（按住潜行 → 漂浮 II 2 秒 + 消耗 1 点耐久）
## 耐久直接写在物品的 minecraft:damage 组件里（max_damage = 40），不使用计分板
##
# 只在胸甲槽（背包位）生效
execute unless items entity @s armor.chest leather_chestplate[custom_data~{killer_item:"jetpack"}] run return 0
# 必须按住潜行
execute unless predicate minecraft:action/is_sneak run return 0
# 已经损坏则不能使用（兜底，正常会在耐久归零时立刻销毁）
execute if items entity @s armor.chest leather_chestplate[custom_data~{killer_item:"jetpack"},damage=40] run return run function minecraft:killerever/special/jetpack_break

# 给漂浮 II 2 秒
effect give @s minecraft:levitation 2 3 true
# 扣除 1 点耐久（物品 damage +1，即耐久 -1）
item modify entity @s armor.chest minecraft:jetpack_use
# 耐久归零：自动销毁 + 提示
execute if items entity @s armor.chest leather_chestplate[custom_data~{killer_item:"jetpack"},damage=40] run function minecraft:killerever/special/jetpack_break
