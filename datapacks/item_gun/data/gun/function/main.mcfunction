# 枪械引擎（gun）每 tick 入口（由 minecraft:main 调用）
# 注意：不硬编码维度，选择器无空间参数时可跨维度工作

# 玩家按 F 换副手键后枪械进入副手：触发补弹或取消补弹
execute as @a if items entity @s weapon.offhand *[custom_data~{gun_data:{is_gun:true}}] run function gun:reload/offhand

# 推进飞行中的弹丸（参数缓存于 marker，飞行中不读取主手物品）
execute as @e[tag=gun.projectile,type=marker] at @s run function gun:projectile/tick

# 只对正在补弹的玩家每 tick 推进计时与进度
execute as @a[tag=gun.reloading] at @s run function gun:reload/tick

# 开火冷却：只对冷却中的玩家每 tick 递减（避免绝对时钟 int32 溢出）
execute as @a[scores={gun.cooldown=1..}] run scoreboard players remove @s gun.cooldown 1
