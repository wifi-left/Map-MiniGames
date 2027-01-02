## 职业战争：武僧（30 杀）
## 皮甲 + 木棍（击退 II、伤害 3、攻速 +0.5）
## 右键「铁山靠」前冲 3 格，对 4 格内敌人造成 3 伤并击退，冷却 25 秒
clear @s
effect clear @s
item replace entity @s armor.chest with minecraft:leather_chestplate[dyed_color=12617247,tooltip_display={hidden_components:[unbreakable,enchantments]},unbreakable={},enchantments={"minecraft:protection":1s}]
item replace entity @s armor.head with minecraft:leather_helmet[dyed_color=14263866,tooltip_display={hidden_components:[unbreakable,enchantments]},unbreakable={},enchantments={"minecraft:protection":1s}]
item replace entity @s armor.feet with minecraft:leather_boots[dyed_color=12617247,unbreakable={}]
item replace entity @s armor.legs with minecraft:leather_leggings[dyed_color=14263866,unbreakable={}]
item replace entity @s container.0 with minecraft:stick[tooltip_display={hidden_components:[unbreakable,attribute_modifiers]},unbreakable={},enchantments={"minecraft:knockback":2},custom_name="§e§l木棒",lore=["§7击退 II，攻速极快"],attribute_modifiers=[{type:"attack_damage",slot:"mainhand",id:"uuid_monk_stick_dmg",amount:3d,operation:"add_value"},{type:"attack_speed",slot:"mainhand",id:"uuid_monk_stick_spd",amount:0d,operation:"add_value"}]] 1
item replace entity @s container.1 with minecraft:carrot_on_a_stick[custom_data={job:"monk"},custom_name="§e§l铁山靠 §7- 右键使用",lore=["§7前冲 3 格","§d对 4 格内敌人造成 3 点伤害并击退","§b冷却：§e25s"],tooltip_display={hidden_components:[unbreakable,enchantments,attribute_modifiers]},unbreakable={},enchantments={"minecraft:unbreaking":1},attribute_modifiers=[{type:"attack_damage",slot:"mainhand",id:"uuid_4894794278636495",amount:0d,operation:"add_value"}]] 1
