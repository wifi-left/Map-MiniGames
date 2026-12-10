execute unless entity @s[gamemode=adventure,team=jumpice] run return fail
execute at @s if predicate minecraft:action/is_sneak run function jumpice/action/heavy_change_block
execute at @s run function jumpice/action/change_block