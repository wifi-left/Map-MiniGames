## 阳光守卫战调试：拆除 15 格内最近装置（用法：以玩家执行 force_remove；不返还资源）
execute at @s as @e[tag=sunward.device,distance=..15,sort=nearest,limit=1] at @s run function minecraft:sunward/tower/remove_impl
tellraw @s ["§a[调试] 已拆除 15 格内最近装置"]
