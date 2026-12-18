##
## 节奏回响：确保执行者玩家快捷栏 0..7 精确摆放 8 件音符物品（执行者为玩家）
## 缺失或错位时先清除该编号的所有副本（clear @s * 覆盖全背包：container、副手、光标与合成格），再精确写回对应快捷栏格
## 不会重复发放；正常布局下每音仅 2 次 items 检测（命中即跳过），保持轻量
##
execute unless items entity @s hotbar.0 minecraft:red_concrete[custom_data~{rhythm_note:1}] run clear @s *[custom_data~{rhythm_note:1}]
execute unless items entity @s hotbar.0 minecraft:red_concrete[custom_data~{rhythm_note:1}] run item replace entity @s hotbar.0 with minecraft:red_concrete[item_name="音符 1",custom_data={rhythm_note:1}] 1
execute unless items entity @s hotbar.1 minecraft:orange_concrete[custom_data~{rhythm_note:2}] run clear @s *[custom_data~{rhythm_note:2}]
execute unless items entity @s hotbar.1 minecraft:orange_concrete[custom_data~{rhythm_note:2}] run item replace entity @s hotbar.1 with minecraft:orange_concrete[item_name="音符 2",custom_data={rhythm_note:2}] 1
execute unless items entity @s hotbar.2 minecraft:yellow_concrete[custom_data~{rhythm_note:3}] run clear @s *[custom_data~{rhythm_note:3}]
execute unless items entity @s hotbar.2 minecraft:yellow_concrete[custom_data~{rhythm_note:3}] run item replace entity @s hotbar.2 with minecraft:yellow_concrete[item_name="音符 3",custom_data={rhythm_note:3}] 1
execute unless items entity @s hotbar.3 minecraft:lime_concrete[custom_data~{rhythm_note:4}] run clear @s *[custom_data~{rhythm_note:4}]
execute unless items entity @s hotbar.3 minecraft:lime_concrete[custom_data~{rhythm_note:4}] run item replace entity @s hotbar.3 with minecraft:lime_concrete[item_name="音符 4",custom_data={rhythm_note:4}] 1
execute unless items entity @s hotbar.4 minecraft:cyan_concrete[custom_data~{rhythm_note:5}] run clear @s *[custom_data~{rhythm_note:5}]
execute unless items entity @s hotbar.4 minecraft:cyan_concrete[custom_data~{rhythm_note:5}] run item replace entity @s hotbar.4 with minecraft:cyan_concrete[item_name="音符 5",custom_data={rhythm_note:5}] 1
execute unless items entity @s hotbar.5 minecraft:blue_concrete[custom_data~{rhythm_note:6}] run clear @s *[custom_data~{rhythm_note:6}]
execute unless items entity @s hotbar.5 minecraft:blue_concrete[custom_data~{rhythm_note:6}] run item replace entity @s hotbar.5 with minecraft:blue_concrete[item_name="音符 6",custom_data={rhythm_note:6}] 1
execute unless items entity @s hotbar.6 minecraft:purple_concrete[custom_data~{rhythm_note:7}] run clear @s *[custom_data~{rhythm_note:7}]
execute unless items entity @s hotbar.6 minecraft:purple_concrete[custom_data~{rhythm_note:7}] run item replace entity @s hotbar.6 with minecraft:purple_concrete[item_name="音符 7",custom_data={rhythm_note:7}] 1
execute unless items entity @s hotbar.7 minecraft:magenta_concrete[custom_data~{rhythm_note:8}] run clear @s *[custom_data~{rhythm_note:8}]
execute unless items entity @s hotbar.7 minecraft:magenta_concrete[custom_data~{rhythm_note:8}] run item replace entity @s hotbar.7 with minecraft:magenta_concrete[item_name="音符 8",custom_data={rhythm_note:8}] 1
