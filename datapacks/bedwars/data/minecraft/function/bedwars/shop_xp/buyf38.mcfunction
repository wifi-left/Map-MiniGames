##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# REPLACED

execute as @s at @s store result score @s bw.tmp.dm run clear @s diamond 0
## Buy.-2
execute if score @s xp matches 12.. run xp add @s -12 levels
execute unless score @s xp matches 12.. run tellraw @s ["§c你的资源不够买这个东西！"]
execute unless score @s xp matches 12.. run playsound minecraft:entity.enderman.teleport player @s ~ ~ ~ 1 0 1
execute if score @s xp matches 12.. run tellraw @s ["§a你购买了 §f防爆玻璃 §7× 4"]
execute if score @s xp matches 12.. run give @s[team=bw.blue] blue_stained_glass[can_place_on=[{blocks:"#minecraft:bwplace"}],tooltip_display={hidden_components:["minecraft:can_place_on","minecraft:can_break"]},can_break=[{blocks:"#minecraft:bedblocks"}]] 4
execute if score @s xp matches 12.. run give @s[team=bw.yellow] yellow_stained_glass[can_place_on=[{blocks:"#minecraft:bwplace"}],tooltip_display={hidden_components:["minecraft:can_place_on","minecraft:can_break"]},can_break=[{blocks:"#minecraft:bedblocks"}]] 4
execute if score @s xp matches 12.. run give @s[team=bw.orange] orange_stained_glass[can_place_on=[{blocks:"#minecraft:bwplace"}],tooltip_display={hidden_components:["minecraft:can_place_on","minecraft:can_break"]},can_break=[{blocks:"#minecraft:bedblocks"}]] 4
execute if score @s xp matches 12.. run give @s[team=bw.black] black_stained_glass[can_place_on=[{blocks:"#minecraft:bwplace"}],tooltip_display={hidden_components:["minecraft:can_place_on","minecraft:can_break"]},can_break=[{blocks:"#minecraft:bedblocks"}]] 4
execute if score @s xp matches 12.. run give @s[team=bw.white] white_stained_glass[can_place_on=[{blocks:"#minecraft:bwplace"}],tooltip_display={hidden_components:["minecraft:can_place_on","minecraft:can_break"]},can_break=[{blocks:"#minecraft:bedblocks"}]] 4
execute if score @s xp matches 12.. run give @s[team=bw.pink] pink_stained_glass[can_place_on=[{blocks:"#minecraft:bwplace"}],tooltip_display={hidden_components:["minecraft:can_place_on","minecraft:can_break"]},can_break=[{blocks:"#minecraft:bedblocks"}]] 4
execute if score @s xp matches 12.. run give @s[team=bw.green] lime_stained_glass[can_place_on=[{blocks:"#minecraft:bwplace"}],tooltip_display={hidden_components:["minecraft:can_place_on","minecraft:can_break"]},can_break=[{blocks:"#minecraft:bedblocks"}]] 4
execute if score @s xp matches 12.. run give @s[team=bw.red] red_stained_glass[can_place_on=[{blocks:"#minecraft:bwplace"}],tooltip_display={hidden_components:["minecraft:can_place_on","minecraft:can_break"]},can_break=[{blocks:"#minecraft:bedblocks"}]] 4

