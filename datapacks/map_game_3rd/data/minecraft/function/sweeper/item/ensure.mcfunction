
##
## 方块扫雷：确保当前玩家快捷栏 0/1 格始终有揭开/标记刷怪蛋（用掉后自动补发）
## 缺失或错位时先清除该编号的所有副本（覆盖全背包/光标/副手），再精确写回对应快捷栏格。
##
execute unless items entity @s hotbar.0 minecraft:allay_spawn_egg[custom_data~{sweeper_tool:1}] run clear @s *[custom_data~{sweeper_tool:1}]
execute unless items entity @s hotbar.0 minecraft:allay_spawn_egg[custom_data~{sweeper_tool:1}] run item replace entity @s hotbar.0 with minecraft:allay_spawn_egg[entity_data={id:"minecraft:marker",Tags:["sweeper.op.reveal"]},can_place_on=[{blocks:["pale_oak_log"]}],tooltip_display={hidden_components:["minecraft:can_place_on","minecraft:can_break"]},custom_data={sweeper_tool:1},item_name="§a揭开工具",lore=["§7右键棋盘隐藏格揭开格子","§70 格会自动扩散"],attribute_modifiers=[{id:"sweeper_reach",amount:20,operation:"add_value",type:"block_interaction_range",display:{type:"override",value:{text:"探测范围",color:"gray"}}}]] 1
execute unless items entity @s hotbar.1 minecraft:mooshroom_spawn_egg[custom_data~{sweeper_tool:2}] run clear @s *[custom_data~{sweeper_tool:2}]
execute unless items entity @s hotbar.1 minecraft:mooshroom_spawn_egg[custom_data~{sweeper_tool:2}] run item replace entity @s hotbar.1 with minecraft:mooshroom_spawn_egg[entity_data={id:"minecraft:marker",Tags:["sweeper.op.flag"]},can_place_on=[{blocks:["pale_oak_log"]},{blocks:["red_concrete"]}],tooltip_display={hidden_components:["minecraft:can_place_on","minecraft:can_break"]},custom_data={sweeper_tool:2},item_name="§c标记工具",lore=["§7右键隐藏格插旗/取消旗","§7标记只作记录，不影响胜负"],attribute_modifiers=[{id:"sweeper_reach",amount:20,operation:"add_value",type:"block_interaction_range",display:{type:"override",value:{text:"探测范围",color:"gray"}}}]] 1
