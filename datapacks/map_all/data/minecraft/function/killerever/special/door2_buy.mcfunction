##
## 巨树度假村：2 号卷帘门（2 金锭）
## 告示牌执行：execute as @p at @s run function minecraft:killerever/special/door2_buy
##
execute unless score killer.state state matches 2 run return run tellraw @s ["§c现在不能使用机关。"]
execute unless score killer.map.now board matches 2 run return run tellraw @s ["§c此机关只在巨树度假村生效。"]
execute unless entity @s[gamemode=adventure] run return 0
execute if score killer.door.d2.state board matches 1..3 run return run tellraw @s ["§c卷帘门正在运行。"]
execute if score killer.door.d2.cd board matches 1.. run return run tellraw @s ["§c卷帘门冷却中，请稍候。"]

scoreboard players set killer.itemcount temp 0
execute store result score killer.itemcount temp run clear @s gold_ingot 0
execute if score killer.itemcount temp matches ..1 run return run tellraw @s ["§c金锭不够（需要 2 个）。"]

clear @s gold_ingot 2
scoreboard players set killer.door.d2.state board 1
scoreboard players set killer.door.d2.t board 0
tellraw @s ["§a已启动 §e2 号卷帘门§a！"]
playsound minecraft:block.iron_door.close player @s ~ ~ ~ 1 1 1
