
##
## 方块扫雷：发给执行者玩家两件操作刷怪蛋（揭开工具 / 标记工具）
## 参考棋类游戏刷怪蛋做法：冒险模式 + can_place_on + marker 实体 + 提高 interaction range。
## 只清理旧操作工具，保留快捷栏第 9 格的说明书。
##
clear @s *[custom_data~{sweeper_tool:1}]
clear @s *[custom_data~{sweeper_tool:2}]
item replace entity @s hotbar.0 with minecraft:allay_spawn_egg[entity_data={id:"minecraft:marker",Tags:["sweeper.op.reveal"]},can_place_on=[{blocks:["pale_oak_log"]}],tooltip_display={hidden_components:["minecraft:can_place_on","minecraft:can_break"]},custom_data={sweeper_tool:1},item_name="§a揭开工具",lore=["§7右键棋盘隐藏格揭开格子","§70 格会自动扩散"],attribute_modifiers=[{id:"sweeper_reach",amount:20,operation:"add_value",type:"block_interaction_range",display:{type:"override",value:{text:"探测范围",color:"gray"}}}]] 1
item replace entity @s hotbar.1 with minecraft:mooshroom_spawn_egg[entity_data={id:"minecraft:marker",Tags:["sweeper.op.flag"]},can_place_on=[{blocks:["pale_oak_log"]},{blocks:["red_concrete"]}],tooltip_display={hidden_components:["minecraft:can_place_on","minecraft:can_break"]},custom_data={sweeper_tool:2},item_name="§c标记工具",lore=["§7右键隐藏格插旗/取消旗","§7标记只作记录，不影响胜负"],attribute_modifiers=[{id:"sweeper_reach",amount:20,operation:"add_value",type:"block_interaction_range",display:{type:"override",value:{text:"探测范围",color:"gray"}}}]] 1
