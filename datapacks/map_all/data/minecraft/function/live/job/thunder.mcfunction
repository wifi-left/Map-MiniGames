## 职业战争：雷神（30 杀）
## 皮甲 + 铁剑 5 伤；右键发射雷弹，命中 4 格范围 7 伤 + 缓慢 2 秒，冷却 40 秒
clear @s
effect clear @s
item replace entity @s armor.chest with minecraft:leather_chestplate[dyed_color=3809146,tooltip_display={hidden_components:[unbreakable,enchantments]},unbreakable={},enchantments={"minecraft:protection":1s}]
item replace entity @s armor.head with minecraft:leather_helmet[dyed_color=5905306,tooltip_display={hidden_components:[unbreakable,enchantments]},unbreakable={},enchantments={"minecraft:protection":1s}]
item replace entity @s armor.feet with minecraft:leather_boots[dyed_color=3809146,unbreakable={}]
item replace entity @s armor.legs with minecraft:leather_leggings[dyed_color=5905306,unbreakable={}]
item replace entity @s container.0 with minecraft:iron_sword[tooltip_display={hidden_components:[unbreakable,attribute_modifiers]},unbreakable={},custom_name=["§b§l雷神之剑"],lore=[["§f5§c♥"]],attribute_modifiers=[{type:"attack_damage",slot:"mainhand",id:"uuid_4894794278636495",amount:5d,operation:"add_value"},{type:"attack_speed",slot:"mainhand",id:"uuid_1145514511455145",amount:-2.4,operation:"add_value"}]] 1
item replace entity @s container.1 with minecraft:carrot_on_a_stick[custom_data={job:"thunder"},custom_name="§b§l雷弹 §7- 右键发射",lore=["§7发射一道雷弹","§d命中时对 4 格内敌人造成 7 点雷伤并缓慢 2 秒","§b冷却：§e40s"],tooltip_display={hidden_components:[unbreakable,enchantments,attribute_modifiers]},unbreakable={},enchantments={"minecraft:unbreaking":1},attribute_modifiers=[{type:"attack_damage",slot:"mainhand",id:"uuid_4894794278636495",amount:0d,operation:"add_value"}]] 1
