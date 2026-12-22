# 放置物统一清理：只清除 marker 记录的对应放置方块，不触碰原有地图方块
execute in killerworld as @e[tag=blaze.place.barricade] at @s if block ~ ~ ~ oak_planks run setblock ~ ~ ~ air
execute in killerworld as @e[tag=blaze.place.trap] at @s if block ~ ~ ~ cobweb run setblock ~ ~ ~ air
execute in killerworld run kill @e[tag=blaze.place]
