##
## 激流回旋：缺少什么就补什么（开局、重生与每秒检查；四把三叉戟 + 靴子 + 返回检查点物品）
##
execute unless items entity @s minecraft:player_inventory trident[custom_data~{riptide_tier:1}] run give @s trident[unbreakable={},enchantments={riptide:1},item_name="激流三叉戟 I",custom_data={riptide_tool:1,riptide_tier:1}] 1
execute unless items entity @s minecraft:player_inventory trident[custom_data~{riptide_tier:2}] run give @s trident[unbreakable={},enchantments={riptide:2},item_name="激流三叉戟 II",custom_data={riptide_tool:1,riptide_tier:2}] 1
execute unless items entity @s minecraft:player_inventory trident[custom_data~{riptide_tier:3}] run give @s trident[unbreakable={},enchantments={riptide:3},item_name="激流三叉戟 III",custom_data={riptide_tool:1,riptide_tier:3},use_cooldown={seconds:5,cooldown_group:"riptide:trident3"}] 1
execute unless items entity @s minecraft:player_inventory trident[custom_data~{riptide_tier:4}] run give @s trident[unbreakable={},enchantments={riptide:4},item_name="激流三叉戟 IV",custom_data={riptide_tool:1,riptide_tier:4},use_cooldown={seconds:10,cooldown_group:"riptide:trident4"}] 1
execute unless items entity @s minecraft:player_inventory paper[custom_data~{riptide_reset:1}] run give @s minecraft:paper[item_model="minecraft:clock",item_name="§e返回检查点 §7- 长按1秒使用",lore=["§7返回上一检查点；未到达检查点则返回起点"],max_stack_size=1,consumable={consume_seconds:1,animation:"none",has_consume_particles:false,on_consume_effects:[],sound:"minecraft:item.book.page_turn"},custom_data={riptide_reset:1}] 1
execute unless items entity @s armor.feet leather_boots[custom_data~{riptide_boots:1}] run item replace entity @s armor.feet with leather_boots[unbreakable={},enchantments={depth_strider:3,binding_curse:1},dyed_color=5636095,item_name="深海探索者 III 靴子",custom_data={riptide_boots:1}]
