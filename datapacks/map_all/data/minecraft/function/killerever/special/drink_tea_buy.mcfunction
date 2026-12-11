##
## 雪山村庄：购买红茶（4 金锭，一次性）
## 告示牌执行：execute as @p at @s run function minecraft:killerever/special/drink_tea_buy
##
execute unless score killer.state state matches 2 run return run tellraw @s ["§c现在不能购买。"]
execute unless score killer.map.now board matches 3 run return run tellraw @s ["§c此饮品只在雪山村庄出售。"]
execute unless entity @s[gamemode=adventure] run return 0

scoreboard players set killer.itemcount temp 0
execute store result score killer.itemcount temp run clear @s gold_ingot 0
execute if score killer.itemcount temp matches ..3 run return run tellraw @s ["§c金锭不够（需要 4 个）。"]

clear @s gold_ingot 4
give @s minecraft:paper[minecraft:custom_data={killer:1,killer_item:"drink",drink:"tea"},minecraft:item_model="minecraft:honey_bottle",minecraft:custom_model_data={floats:[35f]},minecraft:item_name="红茶",minecraft:consumable={sound:"minecraft:entity.generic.drink",has_consume_particles:0b,animation:"drink",consume_seconds:1.0,on_consume_effects:[]},minecraft:use_cooldown={seconds:1,cooldown_group:"killer.drink"},minecraft:max_stack_size=1,minecraft:lore=[[{text:"右键 1 秒饮用",color:"gray",italic:false}],[{text:"清空寒冷，保温 30 秒",color:"gray",italic:false}],[{text:"饮品 · 一次性",color:"dark_gray",italic:false}]]]
tellraw @s ["§a已用 §e4 金锭 §a购买：§b红茶"]
playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2 1
