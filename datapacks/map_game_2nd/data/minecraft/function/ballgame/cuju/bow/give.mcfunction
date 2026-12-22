# 蹴鞠：发放无耐久弓与箭
clear @s *[custom_data~{cuju_bow:1}]
clear @s *[custom_data~{cuju_arrow:1}]
item replace entity @s weapon.mainhand with minecraft:bow[unbreakable={},enchantments={infinity:1},custom_data={cuju_bow:1},item_name={text:"蹴鞠·持球弓",color:"gold"}] 1
give @s minecraft:arrow[custom_data={cuju_arrow:1},item_name={text:"蹴鞠·球",color:"gold"}] 1