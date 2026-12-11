##
## 巨树度假村：断桥（1 金锭，掉落但不淘汰）
## 告示牌执行：execute as @p at @s run function minecraft:killerever/special/bridge_buy
##
execute unless score killer.state state matches 2 run return run tellraw @s ["§c现在不能使用机关。"]
execute unless score killer.map.now board matches 2 run return run tellraw @s ["§c此机关只在巨树度假村生效。"]
execute unless entity @s[gamemode=adventure] run return 0
execute if score killer.door.bridge.state board matches 1 run return run tellraw @s ["§c断桥已经断裂。"]
execute if score killer.door.bridge.cd board matches 1.. run return run tellraw @s ["§c断桥冷却中，请稍候。"]

# 金锭检查
scoreboard players set killer.itemcount temp 0
execute store result score killer.itemcount temp run clear @s gold_ingot 0
execute if score killer.itemcount temp matches ..0 run return run tellraw @s ["§c金锭不够（需要 1 个）。"]

clear @s gold_ingot 1
scoreboard players set killer.door.bridge.state board 1
scoreboard players set killer.door.bridge.t board 0
tellraw @s ["§a已用 §e1 金锭 §a启动断桥！"]
playsound minecraft:block.wood.break player @s ~ ~ ~ 1 0.8 1
