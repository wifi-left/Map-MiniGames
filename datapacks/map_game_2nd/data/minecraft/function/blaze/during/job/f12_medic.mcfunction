# 医疗兵：功能向支援职业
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
scoreboard players set @s blaze.job 12

# 购买的物品
item replace entity @s armor.head with leather_helmet[dyed_color=16777215,unbreakable={},custom_data={blaze:"job"}] 1
item replace entity @s armor.chest with chainmail_chestplate[unbreakable={},custom_data={blaze:"job"},enchantments={binding_curse:1}] 1
item replace entity @s armor.legs with leather_leggings[dyed_color=16777215,unbreakable={},custom_data={blaze:"job"}] 1
item replace entity @s armor.feet with leather_boots[dyed_color=16777215,unbreakable={},custom_data={blaze:"job"}] 1
give @s stone_sword[unbreakable={},custom_data={blaze:"job"}] 1
give @s golden_apple[!food,item_name={text:"治疗波",color:"aqua"},lore=[{text:"长按右键释放：回复附近队友并清除部分负面效果（冷却 15 秒）",color:"gray",italic:false}],custom_model_data={floats:[1f]},consumable={animation:"bow",consume_seconds:0.5,has_consume_particles:false,sound:"block.beacon.activate"},use_cooldown={seconds:15,cooldown_group:"blaze.medic_wave"},max_stack_size=1,custom_data={blaze:"job",blaze_skill:"medic_wave"}] 1
