## 职业战争：重锤手（30 杀）
## 锁链甲 + 重锤 + 8 风弹；右键「腾空」升空后下落用重锤砸地，冷却 25 秒
clear @s
effect clear @s
item replace entity @s armor.chest with minecraft:chainmail_chestplate[tooltip_display={hidden_components:[unbreakable,enchantments]},unbreakable={},enchantments={"minecraft:protection":1s}]
item replace entity @s armor.head with minecraft:chainmail_helmet[tooltip_display={hidden_components:[unbreakable,enchantments]},unbreakable={},enchantments={"minecraft:protection":1s}]
item replace entity @s armor.feet with minecraft:chainmail_boots[tooltip_display={hidden_components:[unbreakable,enchantments]},unbreakable={},enchantments={"minecraft:feather_falling":2s}]
item replace entity @s armor.legs with minecraft:chainmail_leggings[unbreakable={}]
item replace entity @s container.0 with minecraft:mace[unbreakable={},custom_name="§8§l碎地重锤",lore=["§7下落攻击造成额外伤害与击退"],attribute_modifiers=[{id:"attack",type:attack_damage,amount:0.01,operation:add_value,slot:mainhand},{id:"speed",type:attack_speed,amount:-0.95,operation:"add_multiplied_total",slot:"any"}]] 1
item replace entity @s container.1 with minecraft:carrot_on_a_stick[custom_data={job:"breaker"},custom_name="§8§l腾空 §7- 右键使用",lore=["§7短暂升空，随后下落重锤砸地","§b冷却：§e25s"],tooltip_display={hidden_components:[unbreakable,enchantments,attribute_modifiers]},unbreakable={},enchantments={"minecraft:unbreaking":1},attribute_modifiers=[{type:"attack_damage",slot:"mainhand",id:"uuid_4894794278636495",amount:0d,operation:"add_value"}]] 1
