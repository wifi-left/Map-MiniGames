# 特殊载具
execute if score pigfight.settings.vehicle board matches 1 unless items entity @s minecraft:player_inventory carrot_on_a_stick run give @s carrot_on_a_stick[unbreakable={}]
# 武器
execute if score pigfight.settings.weapon board matches 1 unless items entity @s minecraft:player_inventory diamond_spear run give @s diamond_spear[unbreakable={}]
execute if score pigfight.settings.weapon board matches 2 unless items entity @s minecraft:player_inventory iron_sword run give @s iron_sword[unbreakable={}]
execute if score pigfight.settings.weapon board matches 3 unless items entity @s minecraft:player_inventory iron_axe run give @s iron_axe[unbreakable={}]
execute if score pigfight.settings.weapon board matches 3 unless items entity @s minecraft:player_inventory shield run give @s shield[unbreakable={}]
execute if score pigfight.settings.weapon board matches 4 unless items entity @s minecraft:player_inventory iron_pickaxe run give @s iron_pickaxe[unbreakable={}]
execute if score pigfight.settings.weapon board matches 5 unless items entity @s minecraft:player_inventory bow run give @s bow[unbreakable={}]
execute if score pigfight.settings.weapon board matches 5 unless items entity @s minecraft:player_inventory spectral_arrow run give @s spectral_arrow 4

execute if score pigfight.settings.weapon board matches 6 unless items entity @s minecraft:player_inventory mace run give @s mace[unbreakable={},enchantments={},attribute_modifiers=[{id:"remove_damage",amount:4,operation:"add_value",type:"attack_damage"}]] 1
execute if score pigfight.settings.weapon board matches 6 unless items entity @s minecraft:player_inventory netherite_chestplate run item replace entity @s armor.chest with netherite_chestplate[enchantments={protection:5,binding_curse:1},attribute_modifiers=[{amount:60,type:max_health,id:"max_health",operation:add_value,slot:chest}]]
execute if score pigfight.settings.weapon board matches 6 unless items entity @s minecraft:player_inventory wind_charge run give @s wind_charge 4
