##
## 节奏回响：检测执行者玩家缺失的音符并交给判定（执行者为玩家）
## 缺失某编号音符说明该玩家本 tick 丢弃了该编号物品
##
## 缺失判定同时覆盖 container.*、副手、光标与合成格；任一槽位仍持有即不视为丢弃
## 条件链按顺序短路：正常布局只在 container.* 命中一次，保持每 tick 查询量轻量
scoreboard players set rhythm.drop.note temp 1
execute unless items entity @s container.* minecraft:red_concrete[custom_data~{rhythm_note:1}] unless items entity @s weapon.offhand minecraft:red_concrete[custom_data~{rhythm_note:1}] unless items entity @s player.cursor minecraft:red_concrete[custom_data~{rhythm_note:1}] unless items entity @s player.crafting.* minecraft:red_concrete[custom_data~{rhythm_note:1}] run function minecraft:rhythm/input/judge
scoreboard players set rhythm.drop.note temp 2
execute unless items entity @s container.* minecraft:orange_concrete[custom_data~{rhythm_note:2}] unless items entity @s weapon.offhand minecraft:orange_concrete[custom_data~{rhythm_note:2}] unless items entity @s player.cursor minecraft:orange_concrete[custom_data~{rhythm_note:2}] unless items entity @s player.crafting.* minecraft:orange_concrete[custom_data~{rhythm_note:2}] run function minecraft:rhythm/input/judge
scoreboard players set rhythm.drop.note temp 3
execute unless items entity @s container.* minecraft:yellow_concrete[custom_data~{rhythm_note:3}] unless items entity @s weapon.offhand minecraft:yellow_concrete[custom_data~{rhythm_note:3}] unless items entity @s player.cursor minecraft:yellow_concrete[custom_data~{rhythm_note:3}] unless items entity @s player.crafting.* minecraft:yellow_concrete[custom_data~{rhythm_note:3}] run function minecraft:rhythm/input/judge
scoreboard players set rhythm.drop.note temp 4
execute unless items entity @s container.* minecraft:lime_concrete[custom_data~{rhythm_note:4}] unless items entity @s weapon.offhand minecraft:lime_concrete[custom_data~{rhythm_note:4}] unless items entity @s player.cursor minecraft:lime_concrete[custom_data~{rhythm_note:4}] unless items entity @s player.crafting.* minecraft:lime_concrete[custom_data~{rhythm_note:4}] run function minecraft:rhythm/input/judge
scoreboard players set rhythm.drop.note temp 5
execute unless items entity @s container.* minecraft:cyan_concrete[custom_data~{rhythm_note:5}] unless items entity @s weapon.offhand minecraft:cyan_concrete[custom_data~{rhythm_note:5}] unless items entity @s player.cursor minecraft:cyan_concrete[custom_data~{rhythm_note:5}] unless items entity @s player.crafting.* minecraft:cyan_concrete[custom_data~{rhythm_note:5}] run function minecraft:rhythm/input/judge
scoreboard players set rhythm.drop.note temp 6
execute unless items entity @s container.* minecraft:blue_concrete[custom_data~{rhythm_note:6}] unless items entity @s weapon.offhand minecraft:blue_concrete[custom_data~{rhythm_note:6}] unless items entity @s player.cursor minecraft:blue_concrete[custom_data~{rhythm_note:6}] unless items entity @s player.crafting.* minecraft:blue_concrete[custom_data~{rhythm_note:6}] run function minecraft:rhythm/input/judge
scoreboard players set rhythm.drop.note temp 7
execute unless items entity @s container.* minecraft:purple_concrete[custom_data~{rhythm_note:7}] unless items entity @s weapon.offhand minecraft:purple_concrete[custom_data~{rhythm_note:7}] unless items entity @s player.cursor minecraft:purple_concrete[custom_data~{rhythm_note:7}] unless items entity @s player.crafting.* minecraft:purple_concrete[custom_data~{rhythm_note:7}] run function minecraft:rhythm/input/judge
scoreboard players set rhythm.drop.note temp 8
execute unless items entity @s container.* minecraft:magenta_concrete[custom_data~{rhythm_note:8}] unless items entity @s weapon.offhand minecraft:magenta_concrete[custom_data~{rhythm_note:8}] unless items entity @s player.cursor minecraft:magenta_concrete[custom_data~{rhythm_note:8}] unless items entity @s player.crafting.* minecraft:magenta_concrete[custom_data~{rhythm_note:8}] run function minecraft:rhythm/input/judge
