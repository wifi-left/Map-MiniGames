# 新足球模式：仅发放前 3 把剑（木剑/石剑/铁剑；快捷栏 1-3，4-9 留给技能）
clear @s *[custom_data~{football_sword:true}]
item replace entity @s hotbar.0 with minecraft:wooden_sword[unbreakable={},custom_data={ball:true,football_sword:true},item_name={text:"木剑 · 轻触",color:"white"},lore=[{text:"基础伤害最低，适合轻推控球",color:"gray",italic:false}]]
item replace entity @s hotbar.1 with minecraft:stone_sword[unbreakable={},custom_data={ball:true,football_sword:true},enchantments={"minecraft:sharpness":1},item_name={text:"石剑 · 锋利 I",color:"gray"},lore=[{text:"锋利 I：略增伤害与击飞初速",color:"gray",italic:false}]]
item replace entity @s hotbar.2 with minecraft:iron_sword[unbreakable={},custom_data={ball:true,football_sword:true},enchantments={"minecraft:knockback":1},item_name={text:"铁剑 · 击退 I",color:"yellow"},lore=[{text:"击退 I：增强击退距离",color:"gray",italic:false}]]
