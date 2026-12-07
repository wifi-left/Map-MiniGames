advancement revoke @s only minecraft:fishing/on_fish
tellraw @s "\u00a76鱼上钩了！"
execute as @e[type=item] if data entity @s Item.components."minecraft:custom_data"{"fishing.tmp":true} run kill @s