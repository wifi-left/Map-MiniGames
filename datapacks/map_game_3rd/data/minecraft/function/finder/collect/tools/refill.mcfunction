##
## 采蜜大作战：发放/补满工具（执行者为玩家）
## 4 个玻璃瓶 + 1 把剪刀（剪刀 4 次耐久，由物品自带 max_damage/damage 记录，原版交互时自动扣耐久）
##
function minecraft:finder/collect/tools/clear
give @s minecraft:glass_bottle[item_name="玻璃瓶",custom_data={finder_tool:1}] 4
give @s minecraft:shears[item_name="剪刀",custom_data={finder_tool:1},max_damage=4,damage=0,tooltip_display={hidden_components:["minecraft:attribute_modifiers","minecraft:enchantments","minecraft:can_place_on","minecraft:can_break"]}] 1
