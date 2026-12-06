##
## 密室杀手：手枪弹道步进（执行者为开枪者，执行位置为弹道当前点）
## 每步 0.5 格，64 步 = 32 格；碰墙 / 命中 / 走满立刻结束
##
# 打进方块：在方块表面播放命中特效
execute if block ~ ~ ~ #minecraft:gunblock run return run function minecraft:killerever/item/gun_impact

# 把判定用的点实体移到当前弹道点
tp @e[tag=killer.gun.point] ~ ~ ~
# 命中判定：目标胸口（脚上 1.2 格）距弹道点 0.7 格以内
execute as @a[gamemode=adventure,distance=..4,tag=!killer.gun.self] at @s positioned ~ ~1.2 ~ if entity @e[tag=killer.gun.point,distance=..0.7] run function minecraft:killerever/item/gun_hit
execute if entity @a[tag=killer.gun.hit] run return run function minecraft:killerever/item/gun_end

# 弹道轨迹粒子
particle minecraft:dust{color:16776960,scale:0.6} ~ ~ ~ 0 0 0 0 1 normal @a

# 步进 / 到 32 格结束
scoreboard players remove killer.gun.step temp 1
execute if score killer.gun.step temp matches ..0 run return run function minecraft:killerever/item/gun_end
execute positioned ^ ^ ^0.5 run function minecraft:killerever/item/gun_step
