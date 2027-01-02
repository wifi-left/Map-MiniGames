## 职业战争：冰封使者（30 杀）
## 皮甲 + 铁剑 5 伤 + 8 冰球；右键「冰冻药水」：4 格内 4 伤 + 缓慢 3 秒 + 5 秒「冰冻」效果，冷却 35 秒
## 皮革甲可免疫冰冻，因此以缓慢为主、冰冻为辅
clear @s
effect clear @s
item replace entity @s armor.chest with minecraft:leather_chestplate[dyed_color=8375016,tooltip_display={hidden_components:[unbreakable,enchantments]},unbreakable={},enchantments={"minecraft:protection":1s}]
item replace entity @s armor.head with minecraft:leather_helmet[dyed_color=14743551,tooltip_display={hidden_components:[unbreakable,enchantments]},unbreakable={},enchantments={"minecraft:protection":1s}]
item replace entity @s armor.feet with minecraft:leather_boots[dyed_color=8375016,unbreakable={}]
item replace entity @s armor.legs with minecraft:leather_leggings[dyed_color=14743551,unbreakable={}]
item replace entity @s container.0 with minecraft:iron_sword[tooltip_display={hidden_components:[unbreakable,attribute_modifiers]},unbreakable={},custom_name=["§b§l霜冰之剑"],lore=[["§f5§c♥"]],attribute_modifiers=[{type:"attack_damage",slot:"mainhand",id:"uuid_4894794278636495",amount:5d,operation:"add_value"},{type:"attack_speed",slot:"mainhand",id:"uuid_1145514511455145",amount:-2.4,operation:"add_value"}]] 1
item replace entity @s container.1 with minecraft:carrot_on_a_stick[custom_data={job:"icebringer"},custom_name="§b§l冰冻药水 §7- 右键使用",lore=["§d对 4 格内敌人造成 4 点伤害并缓慢 3 秒","§d并施加 5 秒「冰冻」效果（皮革甲免疫）","§b冷却：§e35s"],tooltip_display={hidden_components:[unbreakable,enchantments,attribute_modifiers]},unbreakable={},enchantments={"minecraft:unbreaking":1},attribute_modifiers=[{type:"attack_damage",slot:"mainhand",id:"uuid_4894794278636495",amount:0d,operation:"add_value"}]] 1
give @s minecraft:ice_ball[custom_name="§b冰球",lore=["§7右键投掷，伤害随飞行速度变化"],max_stack_size=64] 256
