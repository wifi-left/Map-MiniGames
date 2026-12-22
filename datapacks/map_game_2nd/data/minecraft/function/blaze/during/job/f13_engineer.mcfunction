# 工程兵：功能向破障/封路职业
# 通用逻辑
scoreboard players set blaze.buy.success board 0
execute at @s run playsound block.note_block.pling player @s ~ ~ ~ 1 2 1
# 需要的金币
scoreboard players set blaze.need board 50

execute if score @s blaze.coin >= blaze.need board run scoreboard players set blaze.buy.success board 1
execute if score blaze.buy.success board matches 1 run tellraw @s ["\u00a7a切换职业成功。\n\u00a7c金币 -",{score:{name:"blaze.need",objective:board},color:red}]
execute if score blaze.buy.success board matches 1 run scoreboard players operation @s blaze.coin -= blaze.need board
execute if score blaze.buy.success board matches 0 run tellraw @s ["\u00a7c切换职业失败！金币不足！"]
execute if score blaze.buy.success board matches 0 at @s run playsound entity.enderman.teleport player @s ~ ~ ~ 1 0 1
execute if score blaze.buy.success board matches 0 run return 0

# 前置条件
clear @s *[custom_data~{blaze:"job"}]
scoreboard players set @s blaze.job 13

# 购买的物品
item replace entity @s armor.head with leather_helmet[dyed_color=10164868,unbreakable={},custom_data={blaze:"job"}] 1
item replace entity @s armor.chest with leather_chestplate[dyed_color=10164868,unbreakable={},custom_data={blaze:"job"},enchantments={binding_curse:1}] 1
item replace entity @s armor.legs with leather_leggings[dyed_color=10164868,unbreakable={},custom_data={blaze:"job"}] 1
item replace entity @s armor.feet with leather_boots[dyed_color=10164868,unbreakable={},custom_data={blaze:"job"}] 1
give @s stone_sword[unbreakable={},custom_data={blaze:"job"}] 1
give @s iron_pickaxe[unbreakable={},custom_data={blaze:"job"},item_name={text:"工程镐",color:"aqua"},lore=[{text:"快速破坏玻璃、栅栏与路障",color:"gray",italic:false}],can_break={blocks:["glass","red_stained_glass","blue_stained_glass","waxed_oxidized_copper_bars","oak_planks"]},tooltip_display={hidden_components:["can_break"]},tool={rules:[{"blocks":["glass","red_stained_glass","blue_stained_glass"],"correct_for_drops":false,"speed":2.0},{"blocks":["waxed_oxidized_copper_bars"],"correct_for_drops":false,"speed":12.0},{"blocks":["oak_planks"],"correct_for_drops":false,"speed":4.0}]}] 1
give @s paper[item_model="oak_planks",item_name={text:"路障",color:"gold"},lore=[{text:"右键地面放置；每回合最多 2 个，可被玻璃/工程镐破坏",color:"gray",italic:false}],custom_model_data={floats:[1f]},consumable={animation:"block",consume_seconds:0.2,has_consume_particles:false,sound:"block.wood.place"},custom_data={blaze:"job",blaze_place:"barricade"}] 2
