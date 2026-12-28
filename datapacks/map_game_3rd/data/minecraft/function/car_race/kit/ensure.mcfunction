##
## 赛车：补发常驻返回物品（hotbar.8；消耗后自动补发）
##
execute unless items entity @s hotbar.8 paper[custom_data~{car_return:1}] run item replace entity @s hotbar.8 with minecraft:paper[item_model="minecraft:clock",item_name="§e返回上一检查点 §7- 长按1秒使用",lore=["§7消耗后回到上一检查点；未过检查点则回起点，保留圈数与检查点进度"],max_stack_size=1,consumable={consume_seconds:1,animation:"none",has_consume_particles:false,on_consume_effects:[],sound:"minecraft:item.book.page_turn"},custom_data={car_return:1}] 1
