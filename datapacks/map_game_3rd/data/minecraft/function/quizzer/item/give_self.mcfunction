##
## 方块问答王：给执行者玩家发放四件彩色回答物品（快捷栏第 2/4/6/8 格，即 hotbar.1/3/5/7）
##
item replace entity @s hotbar.1 with minecraft:red_dye[item_name="§cA · 红色回答",lore=["§7右键使用：提交选项 A","§7提交后本题锁定，其余回答物品清除"],consumable={consume_seconds:0,animation:"none",has_consume_particles:false,on_consume_effects:[],sound:"minecraft:item.book.page_turn"},custom_data={quizzer_ans:1}] 1
item replace entity @s hotbar.3 with minecraft:yellow_dye[item_name="§eB · 黄色回答",lore=["§7右键使用：提交选项 B","§7提交后本题锁定，其余回答物品清除"],consumable={consume_seconds:0,animation:"none",has_consume_particles:false,on_consume_effects:[],sound:"minecraft:item.book.page_turn"},custom_data={quizzer_ans:2}] 1
item replace entity @s hotbar.5 with minecraft:lime_dye[item_name="§aC · 绿色回答",lore=["§7右键使用：提交选项 C","§7提交后本题锁定，其余回答物品清除"],consumable={consume_seconds:0,animation:"none",has_consume_particles:false,on_consume_effects:[],sound:"minecraft:item.book.page_turn"},custom_data={quizzer_ans:3}] 1
item replace entity @s hotbar.7 with minecraft:light_blue_dye[item_name="§bD · 蓝色回答",lore=["§7右键使用：提交选项 D","§7提交后本题锁定，其余回答物品清除"],consumable={consume_seconds:0,animation:"none",has_consume_particles:false,on_consume_effects:[],sound:"minecraft:item.book.page_turn"},custom_data={quizzer_ans:4}] 1
