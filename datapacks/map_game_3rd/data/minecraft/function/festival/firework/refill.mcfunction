##
## 节日游戏：元旦·烟花大战 常驻装备自动补发（执行者 = 存活玩家）
## 用 minecraft:player_inventory 检测背包内是否有弩；烟花火箭必须常驻副手（否则无法装填）
## 红色皮胸甲（绑定诅咒 + 攻击伤害 -100% 属性）常驻胸甲槽
##
execute unless items entity @s armor.chest leather_chestplate[custom_data~{festival_armor:1}] run item replace entity @s armor.chest with minecraft:leather_chestplate[dyed_color=16711680,enchantments={binding_curse:1},attribute_modifiers=[{type:"attack_damage",amount:-1,operation:"add_multiplied_base",id:"festival_no_attack"}],custom_data={festival:1,festival_armor:1}] 1
execute unless items entity @s minecraft:player_inventory crossbow[custom_data~{festival:1}] run give @s crossbow[unbreakable={},enchantments={quick_charge:2},custom_data={festival:1}] 1
execute unless items entity @s weapon.offhand firework_rocket[custom_data~{festival:1}] run item replace entity @s weapon.offhand with minecraft:firework_rocket[fireworks={flight_duration:1,explosions:[{shape:"small_ball",colors:[I;16711680],has_trail:0b,has_twinkle:0b}]},custom_data={festival:1}] 1
