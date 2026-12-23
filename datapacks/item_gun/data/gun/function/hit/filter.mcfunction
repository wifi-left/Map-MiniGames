# 通用目标过滤：执行者=候选实体；通过后打 gun.ok 标签
# 船战过滤档走专用过滤（只命中对方队伍船只，不套用无敌/同队等通用规则）
execute if score #gun.filter temp matches 2 run return run function gun:hit/filter_boat
# 排除创造/旁观玩家（gamemode 选择器自动过滤非玩家）
execute if entity @s[gamemode=creative] run return fail
execute if entity @s[gamemode=spectator] run return fail
# 排除无敌实体与带免疫/忽略标签的实体
execute if data entity @s {Invulnerable:1b} run return fail
execute if entity @s[tag=gun.immune] run return fail
execute if entity @s[tag=gun.ignore] run return fail
execute if entity @s[tag=pve.gunfree] run return fail
# 排除同一弹丸已命中过的目标（穿透/多步重复判定）
execute if score #gun.id temp matches 1.. if score @s gun.hitid = #gun.id temp run return fail
# 排除枪手自身（UUID 四段比较）
execute store result score #gun.t0 temp run data get entity @s UUID[0]
execute store result score #gun.t1 temp run data get entity @s UUID[1]
execute store result score #gun.t2 temp run data get entity @s UUID[2]
execute store result score #gun.t3 temp run data get entity @s UUID[3]
execute if score #gun.t0 temp = #gun.o0 temp if score #gun.t1 temp = #gun.o1 temp if score #gun.t2 temp = #gun.o2 temp if score #gun.t3 temp = #gun.o3 temp run return fail
# 排除同队（发射时按队伍槽位给队友打的标签；仅默认档使用，job_pvp 为单队伍自由混战跳过）
execute if score #gun.filter temp matches 0 if score #gun.slot temp matches 1 if entity @s[tag=gun.ally.1] run return fail
execute if score #gun.filter temp matches 0 if score #gun.slot temp matches 2 if entity @s[tag=gun.ally.2] run return fail
execute if score #gun.filter temp matches 0 if score #gun.slot temp matches 3 if entity @s[tag=gun.ally.3] run return fail
execute if score #gun.filter temp matches 0 if score #gun.slot temp matches 4 if entity @s[tag=gun.ally.4] run return fail
execute if score #gun.filter temp matches 0 if score #gun.slot temp matches 5 if entity @s[tag=gun.ally.5] run return fail
execute if score #gun.filter temp matches 0 if score #gun.slot temp matches 6 if entity @s[tag=gun.ally.6] run return fail
execute if score #gun.filter temp matches 0 if score #gun.slot temp matches 7 if entity @s[tag=gun.ally.7] run return fail
execute if score #gun.filter temp matches 0 if score #gun.slot temp matches 8 if entity @s[tag=gun.ally.8] run return fail
tag @s add gun.ok
