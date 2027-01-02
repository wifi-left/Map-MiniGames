## 职业战争：吸血鬼（20 杀）
## 皮甲（胸甲带 job:vampire 标记）+ 铁剑 5 伤
## 右键「血之汲取」：4 格内敌人 3 伤 + 缓慢，自身回复 2 心，冷却 30 秒
## 被动：击杀敌人回复 2 心（挂在击杀计数 API）
clear @s
effect clear @s
item replace entity @s armor.chest with minecraft:leather_chestplate[dyed_color=7016218,tooltip_display={hidden_components:[unbreakable,enchantments]},unbreakable={},enchantments={"minecraft:protection":1s},custom_data={job:vampire}]
item replace entity @s armor.head with minecraft:leather_helmet[dyed_color=9047851,tooltip_display={hidden_components:[unbreakable,enchantments]},unbreakable={},enchantments={"minecraft:protection":1s}]
item replace entity @s armor.feet with minecraft:leather_boots[dyed_color=7016218,unbreakable={}]
item replace entity @s armor.legs with minecraft:leather_leggings[dyed_color=9047851,unbreakable={}]
item replace entity @s container.0 with minecraft:iron_sword[tooltip_display={hidden_components:[unbreakable,attribute_modifiers]},unbreakable={},custom_name=["§4§l血之刃"],lore=[["§f5§c♥"]],attribute_modifiers=[{type:"attack_damage",slot:"mainhand",id:"uuid_4894794278636495",amount:5d,operation:"add_value"},{type:"attack_speed",slot:"mainhand",id:"uuid_1145514511455145",amount:-2.4,operation:"add_value"}]] 1
item replace entity @s container.1 with minecraft:carrot_on_a_stick[custom_data={job:"vampire"},custom_name="§4§l血之汲取 §7- 右键使用",lore=["§d吸取 4 格内敌人：3 伤 + 缓慢 2 秒","§d命中敌人时回复 2 心","§7击杀敌人回复 2 心","§b冷却：§e30s"],tooltip_display={hidden_components:[unbreakable,enchantments,attribute_modifiers]},unbreakable={},enchantments={"minecraft:unbreaking":1},attribute_modifiers=[{type:"attack_damage",slot:"mainhand",id:"uuid_4894794278636495",amount:0d,operation:"add_value"}]] 1
