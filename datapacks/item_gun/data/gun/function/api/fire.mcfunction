# 枪械引擎统一函数 API 入口
# 执行者 @s = 枪手（必填实体，用于 UUID/队伍/归属与命中钩子）；执行位置=发射点，朝向=发射方向
# 调用前写入 storage gun:api params（字段契约见下），返回 1=成功发射，0=参数缺失或非法
# 常用参数（均可省略，省略用默认值）：
#   profile: line|pierce|scatter|instant|aoe|projectile|fireball|arrow（必填）
#   damage / speed / distance / block_tag / ignore_walls / basic_damage
#   hit_effect / hit_hook / damage_type / projectile_type / bullet_type
#   scatter_count / scatter_angle / aoe_radius / feedback
#   target_filter: default|pve_zombie|pve_zombie_wide|boat|hide_ani|job_pvp；team_id: 0|1|2
# 可选发射点/朝向覆盖（低频宏）：
#   origin:1b + px/py/pz 指定发射点；rot:1b + yaw/pitch 指定朝向；face:1b + fx/fy/fz 指定瞄准点
#   （仅给 rot 时保留调用方执行位置；仅给 origin 时保留调用方朝向）
execute unless entity @s run return 0
execute unless data storage gun:api params run return 0
execute unless data storage gun:api params.profile run return 0

# 行为档白名单校验
scoreboard players set #gun.api.ok temp 0
execute if data storage gun:api params{profile:"line"} run scoreboard players set #gun.api.ok temp 1
execute if data storage gun:api params{profile:"pierce"} run scoreboard players set #gun.api.ok temp 1
execute if data storage gun:api params{profile:"scatter"} run scoreboard players set #gun.api.ok temp 1
execute if data storage gun:api params{profile:"instant"} run scoreboard players set #gun.api.ok temp 1
execute if data storage gun:api params{profile:"aoe"} run scoreboard players set #gun.api.ok temp 1
execute if data storage gun:api params{profile:"projectile"} run scoreboard players set #gun.api.ok temp 1
execute if data storage gun:api params{profile:"fireball"} run scoreboard players set #gun.api.ok temp 1
execute if data storage gun:api params{profile:"arrow"} run scoreboard players set #gun.api.ok temp 1
execute if score #gun.api.ok temp matches 0 run return 0

# 可选上下文覆盖（宏仅在低频发射且调用方显式配置时使用）
execute if data storage gun:api params{origin:1b} if data storage gun:api params{rot:1b} run return run function gun:api/fire_origin_rot with storage gun:api params
execute if data storage gun:api params{origin:1b} unless data storage gun:api params{rot:1b} if data storage gun:api params{face:1b} run return run function gun:api/fire_origin_face with storage gun:api params
execute if data storage gun:api params{origin:1b} unless data storage gun:api params{rot:1b} unless data storage gun:api params{face:1b} run return run function gun:api/fire_origin with storage gun:api params
execute unless data storage gun:api params{origin:1b} if data storage gun:api params{rot:1b} run return run function gun:api/fire_rot with storage gun:api params
return run function gun:api/fire_ctx
