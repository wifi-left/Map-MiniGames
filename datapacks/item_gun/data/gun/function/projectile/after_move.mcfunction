## 返回 1 = 命中/删除，返回 0 = 没命中
# 移动后的阻挡方块检测、目标查询与命中（上下文位置=marker 新位置）
# 弹丸拖尾粒子（每 0.5 格一步一颗，纯指令无 macro）
particle minecraft:dust{color:16755200,scale:0.25} ~ ~ ~ 0 0 0 0 1 normal
# 阻挡方块标签可配置：默认 #minecraft:gunblock；#minecraft:bwplace 为特殊标签；none 或 ignore_walls 跳过
execute unless data entity @s {data:{ignore_walls:1b}} unless data entity @s {data:{block_tag:"#minecraft:bwplace"}} unless data entity @s {data:{block_tag:"none"}} if block ~ ~ ~ #minecraft:gunblock run return run function gun:projectile/remove
execute unless data entity @s {data:{ignore_walls:1b}} if data entity @s {data:{block_tag:"#minecraft:bwplace"}} if block ~ ~ ~ #minecraft:bwplace run return run function gun:projectile/remove

# 缓存过滤参数到全局临时计分项（供通用目标过滤使用）
scoreboard players operation #gun.o0 temp = @s gun.owner0
scoreboard players operation #gun.o1 temp = @s gun.owner1
scoreboard players operation #gun.o2 temp = @s gun.owner2
scoreboard players operation #gun.o3 temp = @s gun.owner3
scoreboard players set #gun.slot temp 0
execute store result score #gun.slot temp run data get entity @s data.team_slot
scoreboard players operation #gun.id temp = @s gun.id
scoreboard players set #gun.filter temp 0
execute store result score #gun.filter temp run data get entity @s data.filter_id
scoreboard players set #gun.team temp 0
execute store result score #gun.team temp run data get entity @s data.team_id

# 每步仅做一次本地 AABB 目标查询（按过滤档选择目标类型）
# 迁移玩法使用对称宽松盒（覆盖眼位到脚部）；默认档保持原有查询不变
execute if data entity @s {data:{filter_id:1}} at @s positioned ~-0.75 ~-1.5 ~-0.75 run tag @e[tag=pve.zombie,dx=1.5,dy=2.5,dz=1.5,tag=!gun.cand,tag=!gun.ok,tag=!gun.immune,tag=!gun.ignore,tag=!pve.gunfree] add gun.cand
execute if data entity @s {data:{filter_id:2}} at @s positioned ~-0.75 ~-3 ~-0.75 run tag @e[type=#boat,tag=btw.boat,dx=1.5,dy=4,dz=1.5,tag=!gun.cand,tag=!gun.ok] add gun.cand
execute if data entity @s {data:{filter_id:3}} at @s positioned ~-0.75 ~-1.5 ~-0.75 run tag @a[team=hide.play.ani,dx=1.5,dy=2.5,dz=1.5,tag=!gun.cand,tag=!gun.ok] add gun.cand
execute if data entity @s {data:{filter_id:4}} at @s positioned ~-0.75 ~-1.5 ~-0.75 run tag @a[team=job_pvp,dx=1.5,dy=2.5,dz=1.5,tag=!gun.cand,tag=!gun.ok] add gun.cand
# pve_zombie_wide（电磁炮/意大利魔法棒）：沿用旧版大判定范围，每次取 7 格内最近僵尸
execute if data entity @s {data:{filter_id:5}} at @s run tag @e[tag=pve.zombie,distance=..7,sort=nearest,limit=1,tag=!gun.cand,tag=!gun.ok,tag=!gun.immune,tag=!gun.ignore,tag=!pve.gunfree] add gun.cand
execute unless data entity @s {data:{filter_id:1}} unless data entity @s {data:{filter_id:2}} unless data entity @s {data:{filter_id:3}} unless data entity @s {data:{filter_id:4}} unless data entity @s {data:{filter_id:5}} as @e[type=#gun:mobs_and_player,dx=-0.75,dy=-0.75,dz=-0.75,tag=!gun.cand,tag=!gun.ok,tag=!gun.immune,tag=!gun.ignore,tag=!pve.gunfree] run tag @s add gun.cand
execute as @e[tag=gun.cand] run function gun:hit/filter
tag @e[tag=gun.cand] remove gun.cand

# 有候选目标则进入命中结算
scoreboard players set #gun.hit.discarded temp 0
execute if entity @e[tag=gun.ok] store result score #gun.hit.discarded temp run function gun:projectile/resolve_hit
# 击中且被移除返回1
execute if score #gun.hit.discarded temp matches 2 run return 1
# 距离耗尽：移除（重新读取 marker 数据，避免被命中流程的临时分数干扰）
execute if entity @s store result score #gun.left temp run data get entity @s data.left
# 没步数了直接返回1结束。
execute if entity @s if score #gun.left temp matches ..0 if function gun:projectile/remove run return 1
# 没击中，返回0继续。
return 0