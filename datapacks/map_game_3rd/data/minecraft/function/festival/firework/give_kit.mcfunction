##
## 节日游戏：元旦·烟花大战 单名玩家初始装备（执行者 = 玩家）
## 弩：主手，不毁 + 快速装填 II；烟花火箭：副手（必须放副手才能装填）
## 红色皮胸甲：绑定诅咒 + 攻击伤害 -100% 属性（避免近战）
## 烟花火箭含 1 个爆裂效果（entity_hurt_player 需要 fireworks 伤害）
##
clear @s
item replace entity @s armor.chest with minecraft:leather_chestplate[dyed_color=16711680,enchantments={binding_curse:1},attribute_modifiers=[{type:"attack_damage",amount:-1,operation:"add_multiplied_base",id:"festival_no_attack"}],custom_data={festival:1,festival_armor:1}] 1
item replace entity @s weapon.mainhand with minecraft:crossbow[unbreakable={},enchantments={quick_charge:2},custom_data={festival:1}] 1
item replace entity @s weapon.offhand with minecraft:firework_rocket[fireworks={flight_duration:1,explosions:[{shape:"small_ball",colors:[I;16711680],has_trail:0b,has_twinkle:0b}]},custom_data={festival:1}] 1
