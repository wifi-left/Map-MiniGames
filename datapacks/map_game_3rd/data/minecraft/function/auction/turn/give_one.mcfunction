##
## 盲盒拍卖会：给单个可出价玩家发放 +5/+10/+25/+50/放弃 举牌物品（执行者为玩家）
## 金币不足 +5 时自动退出本轮
##
scoreboard players operation auction.need5 board = auction.price board
scoreboard players add auction.need5 board 5
scoreboard players operation auction.need10 board = auction.price board
scoreboard players add auction.need10 board 10
scoreboard players operation auction.need25 board = auction.price board
scoreboard players add auction.need25 board 25
scoreboard players operation auction.need50 board = auction.price board
scoreboard players add auction.need50 board 50

execute if score @s auction.gold < auction.need5 board run function minecraft:auction/turn/auto_exit
execute if score @s auction.gold < auction.need5 board run return 0

item replace entity @s hotbar.0 with air
item replace entity @s hotbar.1 with air
item replace entity @s hotbar.2 with air
item replace entity @s hotbar.3 with air
item replace entity @s hotbar.4 with air

item replace entity @s hotbar.0 with paper[item_model="iron_nugget",item_name="§a+5 加价牌",lore=["§7右键使用：当前价 +5 金币","§7随时可出价，直到本轮结束"],max_stack_size=1,consumable={consume_seconds:0,animation:"none",has_consume_particles:false,on_consume_effects:[],sound:"minecraft:ui.button.click"},custom_data={auction_bid:5}] 1
execute if score @s auction.gold >= auction.need10 board run item replace entity @s hotbar.1 with paper[item_model="lime_dye",item_name="§a+10 加价牌",lore=["§7右键使用：当前价 +10 金币","§7随时可出价，直到本轮结束"],max_stack_size=1,consumable={consume_seconds:0,animation:"none",has_consume_particles:false,on_consume_effects:[],sound:"minecraft:ui.button.click"},custom_data={auction_bid:10}] 1
execute if score @s auction.gold >= auction.need25 board run item replace entity @s hotbar.2 with paper[item_model="diamond",item_name="§b+25 加价牌",lore=["§7右键使用：当前价 +25 金币","§7随时可出价，直到本轮结束"],max_stack_size=1,consumable={consume_seconds:0,animation:"none",has_consume_particles:false,on_consume_effects:[],sound:"minecraft:ui.button.click"},custom_data={auction_bid:25}] 1
execute if score @s auction.gold >= auction.need50 board run item replace entity @s hotbar.3 with paper[item_model="gold_ingot",item_name="§6+50 加价牌",lore=["§7右键使用：当前价 +50 金币","§7随时可出价，直到本轮结束"],max_stack_size=1,consumable={consume_seconds:0,animation:"none",has_consume_particles:false,on_consume_effects:[],sound:"minecraft:ui.button.click"},custom_data={auction_bid:50}] 1
item replace entity @s hotbar.4 with paper[item_model="red_dye",item_name="§c放弃牌",lore=["§7右键使用：放弃本轮竞价机会"],max_stack_size=1,consumable={consume_seconds:0,animation:"none",has_consume_particles:false,on_consume_effects:[],sound:"minecraft:ui.button.click"},custom_data={auction_bid:0}] 1
