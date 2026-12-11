##
## 雪山村庄：购买伏特加（3 金锭，一次性）
## 告示牌执行：execute as @p at @s run function minecraft:killerever/special/drink_vodka_buy
##
execute unless score killer.state state matches 2 run return run tellraw @s ["§c现在不能购买。"]
execute unless score killer.map.now board matches 3 run return run tellraw @s ["§c此饮品只在雪山村庄出售。"]
execute unless entity @s[gamemode=adventure] run return 0

scoreboard players set killer.itemcount temp 0
execute store result score killer.itemcount temp run clear @s gold_ingot 0
execute if score killer.itemcount temp matches ..2 run return run tellraw @s ["§c金锭不够（需要 3 个）。"]

clear @s gold_ingot 3
give @s minecraft:paper[minecraft:custom_data={killer:1,killer_item:"drink",drink:"vodka"},minecraft:item_model="minecraft:glass_bottle",minecraft:custom_model_data={floats:[34f]},minecraft:item_name="伏特加",minecraft:consumable={sound:"minecraft:entity.generic.drink",has_consume_particles:0b,animation:"drink",consume_seconds:1.0,on_consume_effects:[]},minecraft:use_cooldown={seconds:1,cooldown_group:"killer.drink"},minecraft:max_stack_size=1,minecraft:lore=[[{text:"右键 1 秒饮用",color:"gray",italic:false}],[{text:"速度 II 10 秒，但寒冷 +40",color:"gray",italic:false}],[{text:"饮品 · 一次性",color:"dark_gray",italic:false}]]]
tellraw @s ["§a已用 §e3 金锭 §a购买：§b伏特加"]
playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2 1
