##
## 密室杀手：地上的飞刀（以物品实体为 @s，只有投掷者能捡）
##
scoreboard players operation killer.uid temp = @s park.uuid
scoreboard players set killer.picked temp 0
execute as @a[gamemode=adventure,distance=..1.5] if score @s park.uuid = killer.uid temp run function minecraft:killerever/item/knife_pickup
execute if score killer.picked temp matches 1 run kill @s
