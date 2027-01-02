execute if data entity @s item.components."minecraft:enchantments"."minecraft:loyalty" run return fail
# tellraw @a [{nbt:"{}",entity:"@s"}]
execute if dimension overworld run kill @s