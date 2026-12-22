# 调试：按当前视线尝试放置一个路障（不消耗物品）
tag @s remove blaze.place.ok
function minecraft:blaze/place/attempt_barricade
execute if entity @s[tag=blaze.place.ok] run tellraw @s ["§a[烽火调试] 路障放置成功。"]
execute unless entity @s[tag=blaze.place.ok] run tellraw @s ["§c[烽火调试] 未找到合适位置或已达上限。"]
tag @s remove blaze.place.ok
