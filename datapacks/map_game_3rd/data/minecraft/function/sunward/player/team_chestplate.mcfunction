##
## 阳光守卫战：按红/蓝队穿上对应颜色、绑定诅咒的皮革胸甲
## 攻击伤害 -100% 与护甲值作为 attribute_modifiers 挂在胸甲上（不再对玩家执行 /attribute）
##
execute if entity @s[tag=sunward.red] run item replace entity @s armor.chest with leather_chestplate[unbreakable={},enchantments={"minecraft:binding_curse":1s},dyed_color=16711680,attribute_modifiers=[{type:"attack_damage",amount:-1,id:"sunward.noattack",operation:"add_multiplied_base"},{type:"armor",amount:3,id:"sunward.armor",operation:"add_value"}]]
execute if entity @s[tag=sunward.blue] run item replace entity @s armor.chest with leather_chestplate[unbreakable={},enchantments={"minecraft:binding_curse":1s},dyed_color=255,attribute_modifiers=[{type:"attack_damage",amount:-1,id:"sunward.noattack",operation:"add_multiplied_base"},{type:"armor",amount:3,id:"sunward.armor",operation:"add_value"}]]
