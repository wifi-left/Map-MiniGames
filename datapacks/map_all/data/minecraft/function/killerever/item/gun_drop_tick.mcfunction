##
## 密室杀手：地上的枪（以物品实体为 @s，开枪者本人和杀手不能捡）
##
scoreboard players operation killer.uid temp = @s park.uuid
scoreboard players set killer.picked temp 0
execute as @a[tag=!killer.killer,gamemode=adventure,distance=..1.5] unless score @s park.uuid = killer.uid temp run function minecraft:killerever/item/gun_pickup
execute if score killer.picked temp matches 1 run kill @s
