execute if entity @s[tag=dm.fire] run function minecraft:blaze/dm/bullet/fire_burst
execute if entity @s unless entity @s[tag=dm.fire] run function minecraft:blaze/dm/bullet/remove
