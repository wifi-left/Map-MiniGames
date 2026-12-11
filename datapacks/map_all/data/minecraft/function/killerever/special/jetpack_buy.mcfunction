##
## 碑谷：购买飞行背包（5 金锭 / 40 耐久，不限购买数量）
## 购买后放入背包，需要玩家自行穿戴到胸甲槽
## 告示牌执行：execute as @p at @s run function minecraft:killerever/special/jetpack_buy
##
execute unless score killer.state state matches 2..99 run return run tellraw @s ["§c现在不能购买。"]
execute unless score killer.map.now board matches 4 run return run tellraw @s ["§c飞行背包只能在碑谷购买。"]
execute unless entity @s[gamemode=adventure] run return 0

# 金锭检查
scoreboard players set killer.itemcount temp 0
execute store result score killer.itemcount temp run clear @s gold_ingot 0
execute if score killer.itemcount temp matches ..4 run return run tellraw @s ["§c金锭不够（需要 5 个）。"]

clear @s gold_ingot 5
give @s minecraft:leather_chestplate[minecraft:custom_data={killer:1,killer_item:"jetpack"},minecraft:dyed_color=4868682,minecraft:item_model="minecraft:elytra",minecraft:item_name="飞行背包",minecraft:max_damage=40,minecraft:damage=0,minecraft:max_stack_size=1,minecraft:lore=[[{text:"按住潜行：每秒漂浮 II 2 秒",color:"gray",italic:false}],[{text:"每秒消耗 1 点耐久（共 40 点）",color:"gray",italic:false}],[{text:"需要穿戴在胸甲槽才会生效",color:"dark_gray",italic:false}]]]
tellraw @s ["§a已用 §e5 金锭 §a购买：§b飞行背包 §7（40 耐久）\n§7已放入背包，请穿戴到§b胸甲槽§7后按住潜行飞行。"]
playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2 1
