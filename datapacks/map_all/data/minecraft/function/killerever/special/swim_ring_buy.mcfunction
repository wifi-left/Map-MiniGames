##
## 巨树度假村：购买泳圈（2 金锭，一次性）
## 告示牌执行：execute as @p at @s run function minecraft:killerever/special/swim_ring_buy
##
execute unless score killer.state state matches 2 run return run tellraw @s ["§c现在不能购买。"]
execute unless score killer.map.now board matches 2 run return run tellraw @s ["§c此道具只在巨树度假村出售。"]
execute unless entity @s[gamemode=adventure] run return 0

scoreboard players set killer.itemcount temp 0
execute store result score killer.itemcount temp run clear @s gold_ingot 0
execute if score killer.itemcount temp matches ..1 run return run tellraw @s ["§c金锭不够（需要 2 个）。"]

clear @s gold_ingot 2
give @s minecraft:nautilus_shell[minecraft:custom_data={killer:1,killer_item:"swim_ring"},minecraft:item_model="minecraft:cauldron",minecraft:custom_model_data={floats:[31f]},minecraft:item_name="泳圈",minecraft:consumable={sound:"minecraft:item.bottle.fill",has_consume_particles:0b,animation:"drink",consume_seconds:1.0,on_consume_effects:[]},minecraft:use_cooldown={seconds:1,cooldown_group:"killer.swim"},minecraft:max_stack_size=1,minecraft:lore=[[{text:"右键 1 秒：30 秒海豚的恩惠 + 水下呼吸",color:"gray",italic:false}],[{text:"一次性道具",color:"dark_gray",italic:false}]]]
tellraw @s ["§a已用 §e2 金锭 §a购买：§b泳圈"]
playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2 1
