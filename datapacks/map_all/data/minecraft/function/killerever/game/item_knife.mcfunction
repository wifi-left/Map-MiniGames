##
## 密室杀手：飞刀物品（paper 基底 + 剑模型定义 + consumable）
## 没装材质包时回退为原版铁剑外观
## 攻击伤害 +6（原 +1，即额外 +5），属性不在 tooltip 显示
##
give @s minecraft:paper[minecraft:custom_data={killer:1,killer_item:"knife"},minecraft:custom_model_data={floats:[29f]},minecraft:item_model="minecraft:iron_sword",minecraft:consumable={sound:"minecraft:item.brush.brushing.gravel",has_consume_particles:0b,animation:"spear",consume_seconds:0.1,on_consume_effects:[]},minecraft:attribute_modifiers=[{id:"killer.knife.atk",type:"attack_damage",amount:6,operation:"add_value",slot:"mainhand"}],minecraft:tooltip_display={hidden_components:["attribute_modifiers"]},minecraft:item_name="飞刀",minecraft:max_stack_size=1,minecraft:lore=[[{text:"左键：捅人（一击淘汰）",color:"gray",italic:false}],[{text:"右键：丢出飞刀",color:"gray",italic:false}]]]
