##
## 躲猫猫：猎人道具维持（刀 / 枪 / 冲刺飞行 / 护甲）
##
execute unless entity @s[team=hide.play.hun] run return 0
execute unless items entity @s hotbar.0 stick[custom_data~{hide_knife:1}] run clear @s stick[custom_data~{hide_knife:1}]
execute unless items entity @s hotbar.0 stick[custom_data~{hide_knife:1}] run item replace entity @s hotbar.0 with stick[custom_data={hide_knife:1},item_name='\u00a7c刀',item_model="stone_hoe",enchantment_glint_override=true,unbreakable={}]
clear @s carrot_on_a_stick[custom_data~{hide_use:"knife"}]
clear @s iron_sword[custom_data~{hide_knife:1}]
execute unless items entity @s hotbar.1 carrot_on_a_stick[custom_data~{hide_use:"gun"}] run item replace entity @s hotbar.1 with carrot_on_a_stick[unbreakable={},custom_data={hide_use:"gun"},custom_name="\u00a7c手枪\u00a77 - 右键（24 格）",use_cooldown={seconds:8,cooldown_group:"hide:gun"},item_model="crossbow"]
execute unless items entity @s hotbar.8 carrot_on_a_stick[custom_data~{fly_arrow:1}] run item replace entity @s hotbar.8 with carrot_on_a_stick[unbreakable={},custom_data={fly_arrow:1},custom_name="\u00a7b冲刺飞行\u00a77 - 右键点击",use_cooldown={seconds:18,cooldown_group:"hide:fly.hun"},item_model="snowball"]
execute unless items entity @s armor.head red_banner run item replace entity @s armor.head with red_banner[enchantments={"minecraft:binding_curse":1}]
execute unless items entity @s armor.chest leather_chestplate run item replace entity @s armor.chest with leather_chestplate[unbreakable={},enchantments={"minecraft:binding_curse":1}]
execute unless items entity @s armor.legs leather_leggings run item replace entity @s armor.legs with leather_leggings[unbreakable={},enchantments={"minecraft:binding_curse":1}]
execute unless items entity @s armor.feet leather_boots run item replace entity @s armor.feet with leather_boots[unbreakable={},enchantments={"minecraft:binding_curse":1},attribute_modifiers=[{type:"movement_speed",slot:"feet",id:"hidefeet1",amount:0.03,operation:"add_value"},{type:"jump_strength",slot:"feet",id:"hidefeet2",amount:0.4,operation:"add_value"},{type:"safe_fall_distance",slot:"feet",id:"hidefeet3",amount:5,operation:"add_value"},{type:"water_movement_efficiency",slot:"feet",id:"hidefeet4",amount:0.5,operation:"add_value"}]]
