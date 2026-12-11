##
## 巨树度假村：购买游客地图（6 金锭，一次性）
## 告示牌执行：execute as @p at @s run function minecraft:killerever/special/tourist_map_buy
##
execute unless score killer.state state matches 2 run return run tellraw @s ["§c现在不能购买。"]
execute unless score killer.map.now board matches 2 run return run tellraw @s ["§c此道具只在巨树度假村出售。"]
execute unless entity @s[gamemode=adventure] run return 0

scoreboard players set killer.itemcount temp 0
execute store result score killer.itemcount temp run clear @s gold_ingot 0
execute if score killer.itemcount temp matches ..5 run return run tellraw @s ["§c金锭不够（需要 6 个）。"]

clear @s gold_ingot 6
give @s minecraft:paper[minecraft:custom_data={killer:1,killer_item:"tourist_map"},minecraft:item_model="minecraft:map",minecraft:item_name="游客地图",minecraft:consumable={sound:"minecraft:item.book.page_turn",has_consume_particles:0b,animation:"spyglass",consume_seconds:1.0,on_consume_effects:[]},minecraft:use_cooldown={seconds:1,cooldown_group:"killer.map"},minecraft:max_stack_size=1,minecraft:lore=[[{text:"右键 1 秒：显示最近两名玩家的距离（3 秒）",color:"gray",italic:false}],[{text:"一次性道具",color:"dark_gray",italic:false}]]]
tellraw @s ["§a已用 §e6 金锭 §a购买：§b游客地图"]
playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2 1
