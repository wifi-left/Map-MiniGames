## 职业战争：冰霜法师（30 杀）
## 皮甲 + 铁剑 5 伤；右键发射冰弹，命中 4 格范围 4 伤 + 缓慢 3 秒，冷却 35 秒
clear @s
effect clear @s
item replace entity @s armor.chest with minecraft:leather_chestplate[dyed_color=6270928,tooltip_display={hidden_components:[unbreakable,enchantments]},unbreakable={},enchantments={"minecraft:protection":1s}]
item replace entity @s armor.head with minecraft:leather_helmet[dyed_color=12577013,tooltip_display={hidden_components:[unbreakable,enchantments]},unbreakable={},enchantments={"minecraft:protection":1s}]
item replace entity @s armor.feet with minecraft:leather_boots[dyed_color=6270928,unbreakable={}]
item replace entity @s armor.legs with minecraft:leather_leggings[dyed_color=12577013,unbreakable={}]
item replace entity @s container.0 with minecraft:iron_sword[tooltip_display={hidden_components:[unbreakable,attribute_modifiers]},unbreakable={},custom_name=["§b§l霜寒之剑"],lore=[["§f5§c♥"]],attribute_modifiers=[{type:"attack_damage",slot:"mainhand",id:"uuid_4894794278636495",amount:5d,operation:"add_value"},{type:"attack_speed",slot:"mainhand",id:"uuid_1145514511455145",amount:-2.4,operation:"add_value"}]] 1
item replace entity @s container.1 with minecraft:carrot_on_a_stick[custom_data={job:"frost"},custom_name="§b§l冰弹 §7- 右键发射",lore=["§7发射一道冰弹","§d命中时对 4 格内敌人造成 4 点伤害并缓慢 3 秒","§b冷却：§e35s"],tooltip_display={hidden_components:[unbreakable,enchantments,attribute_modifiers]},unbreakable={},enchantments={"minecraft:unbreaking":1},attribute_modifiers=[{type:"attack_damage",slot:"mainhand",id:"uuid_4894794278636495",amount:0d,operation:"add_value"}]] 1
