## 阳光守卫战调试：升级 15 格内最近装置（用法：以玩家执行 force_upgrade；仍按正常扣费）
execute at @s as @e[tag=sunward.device,distance=..15,sort=nearest,limit=1] at @s run function minecraft:sunward/tower/upgrade_impl
tellraw @s ["§a[调试] 已尝试升级 15 格内最近装置（需附近存在装置且阳光足够）"]
