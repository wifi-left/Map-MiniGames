##
## 节奏回响：给执行者玩家快捷栏 0..7 发放 8 件音符物品（执行者为玩家）
##
# 先清除旧音符物品，避免玩家移动过物品后产生重复
function minecraft:rhythm/item/clear_self
item replace entity @s hotbar.0 with minecraft:red_concrete[item_name="音符 1",custom_data={rhythm_note:1}] 1
item replace entity @s hotbar.1 with minecraft:orange_concrete[item_name="音符 2",custom_data={rhythm_note:2}] 1
item replace entity @s hotbar.2 with minecraft:yellow_concrete[item_name="音符 3",custom_data={rhythm_note:3}] 1
item replace entity @s hotbar.3 with minecraft:lime_concrete[item_name="音符 4",custom_data={rhythm_note:4}] 1
item replace entity @s hotbar.4 with minecraft:cyan_concrete[item_name="音符 5",custom_data={rhythm_note:5}] 1
item replace entity @s hotbar.5 with minecraft:blue_concrete[item_name="音符 6",custom_data={rhythm_note:6}] 1
item replace entity @s hotbar.6 with minecraft:purple_concrete[item_name="音符 7",custom_data={rhythm_note:7}] 1
item replace entity @s hotbar.7 with minecraft:magenta_concrete[item_name="音符 8",custom_data={rhythm_note:8}] 1
