advancement revoke @s from blaze/root
execute unless entity @s[team=blaze.team.a] unless entity @s[team=blaze.team.b] run return run tellraw @s ["\u00a7c你不应该能得到这个物品。"]
function minecraft:blaze/place/attempt_barricade
execute unless entity @s[tag=blaze.place.ok] run function minecraft:blaze/place/refund_barricade
execute unless entity @s[tag=blaze.place.ok] run tellraw @s ["\u00a7c此处无法放置路障（需要空气且下方为实心方块）。"]
tag @s remove blaze.place.ok
