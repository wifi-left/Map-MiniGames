## 阳光守卫战调试：在 12 格内最近空塔位强制放置指定类型装置（用法：以玩家执行 force_place {type:2}；仍按正常扣费）
$scoreboard players set #sunward.place.type temp $(type)
execute at @s as @e[type=interaction,tag=sunward.site,distance=..12,sort=nearest,limit=1] at @s run function minecraft:sunward/tower/place
$tellraw @s ["§a[调试] 已尝试在最近塔位强制放置类型 $(type)（需在 12 格内空塔位且阳光足够）"]
