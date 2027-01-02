## 职业战争：毒箭猎手（10 杀）
## 皮甲 + 弓 + 32 支中毒箭，无主动技能
clear @s
effect clear @s
item replace entity @s armor.chest with minecraft:leather_chestplate[dyed_color=3038751,tooltip_display={hidden_components:[unbreakable,enchantments]},unbreakable={},enchantments={"minecraft:protection":1s}]
item replace entity @s armor.head with minecraft:leather_helmet[dyed_color=3963434,tooltip_display={hidden_components:[unbreakable,enchantments]},unbreakable={},enchantments={"minecraft:protection":1s}]
item replace entity @s armor.feet with minecraft:leather_boots[dyed_color=3038751,unbreakable={}]
item replace entity @s armor.legs with minecraft:leather_leggings[dyed_color=3963434,unbreakable={}]
item replace entity @s container.0 with minecraft:bow[unbreakable={},custom_name="§2§l毒猎弓",lore=["§7使用中毒箭射击敌人"]] 1
item replace entity @s container.1 with minecraft:tipped_arrow[potion_contents={custom_effects:[{id:"minecraft:poison",amplifier:0,duration:600}]},custom_name="§2中毒箭",lore=["§7命中后使敌人中毒"]] 32
