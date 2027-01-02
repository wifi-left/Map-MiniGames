##
## 宝石大劫案：单个玩家的持宝显示、非持宝清理与武器补发（执行者=玩家）
##
## 持宝者：头顶图案旗帜、副手与物品栏显示“宝石”、获得缓慢
execute if entity @s[tag=gemheist.carry,gamemode=adventure] unless items entity @s armor.head minecraft:white_banner[custom_data~{gemheist_carry_banner:1}] run item replace entity @s armor.head with minecraft:white_banner[enchantments={binding_curse:1},custom_data={gemheist_carry_banner:1},banner_patterns=[{pattern:"stripe_bottom",color:"red"},{pattern:"stripe_top",color:"red"},{pattern:"circle",color:"yellow"},{pattern:"border",color:"black"}]] 1
execute if entity @s[tag=gemheist.carry,gamemode=adventure] unless items entity @s weapon.offhand minecraft:diamond[custom_data~{gemheist_gem:1}] run item replace entity @s weapon.offhand with minecraft:diamond[item_name="宝石",custom_data={gemheist_gem:1},attribute_modifiers=[{id:"gemheist.carry",type:"attack_damage",amount:-10.0d,operation:"add_value",slot:"offhand"}]] 1
execute if entity @s[tag=gemheist.carry,gamemode=adventure] unless items entity @s hotbar.8 minecraft:diamond[custom_data~{gemheist_gem:1}] run item replace entity @s hotbar.8 with minecraft:diamond[item_name="宝石",custom_data={gemheist_gem:1},attribute_modifiers=[{id:"gemheist.carry",type:"attack_damage",amount:-10.0d,operation:"add_value",slot:"offhand"}]] 1
execute if entity @s[tag=gemheist.carry,gamemode=adventure] run effect give @s minecraft:slowness 1 0 true
## 未持宝者：移除头顶旗帜、副手/物品栏宝石与缓慢
execute if entity @s[tag=!gemheist.carry,gamemode=adventure] if items entity @s armor.head minecraft:white_banner[custom_data~{gemheist_carry_banner:1}] run item replace entity @s armor.head with air
execute if entity @s[tag=!gemheist.carry,gamemode=adventure] unless items entity @s weapon.offhand air run item replace entity @s weapon.offhand with air
execute if entity @s[tag=!gemheist.carry,gamemode=adventure] if items entity @s hotbar.8 minecraft:diamond[custom_data~{gemheist_gem:1}] run item replace entity @s hotbar.8 with air
execute if entity @s[tag=!gemheist.carry,gamemode=adventure] run effect clear @s minecraft:slowness
## 武器丢失时补发到快捷栏第一格（不强制主手）
execute if entity @s[tag=!gemheist.dead,gamemode=adventure] unless items entity @s minecraft:player_inventory minecraft:wooden_sword run function minecraft:gemheist/items/give_weapon
