## 职业战争：狂战士（10 杀）
## 皮甲 + 铁剑 6 伤；右键「狂暴」力量 I + 速度 I 6 秒，冷却 30 秒
clear @s
effect clear @s
item replace entity @s armor.chest with minecraft:leather_chestplate[dyed_color=8003359,tooltip_display={hidden_components:[unbreakable,enchantments]},unbreakable={},enchantments={"minecraft:protection":1s}]
item replace entity @s armor.head with minecraft:leather_helmet[dyed_color=10103595,tooltip_display={hidden_components:[unbreakable,enchantments]},unbreakable={},enchantments={"minecraft:protection":1s}]
item replace entity @s armor.feet with minecraft:leather_boots[dyed_color=8003359,unbreakable={}]
item replace entity @s armor.legs with minecraft:leather_leggings[dyed_color=10103595,unbreakable={}]
item replace entity @s container.0 with minecraft:iron_sword[tooltip_display={hidden_components:[unbreakable,attribute_modifiers]},unbreakable={},custom_name=["§c§l狂战之剑"],lore=[["§f5§c♥"]],attribute_modifiers=[{type:"attack_damage",slot:"mainhand",id:"uuid_4894794278636495",amount:5d,operation:"add_value"},{type:"attack_speed",slot:"mainhand",id:"uuid_1145514511455145",amount:-2.7,operation:"add_value"}]] 1
item replace entity @s container.1 with minecraft:carrot_on_a_stick[custom_data={job:"berserk"},custom_name="§c§l狂暴 §7- 右键使用",lore=["§7力量 I + 速度 I + 急迫 I，持续 6 秒","§b冷却：§e30s"],tooltip_display={hidden_components:[unbreakable,enchantments,attribute_modifiers]},unbreakable={},enchantments={"minecraft:unbreaking":1},attribute_modifiers=[{type:"attack_damage",slot:"mainhand",id:"uuid_4894794278636495",amount:0d,operation:"add_value"}]] 1
