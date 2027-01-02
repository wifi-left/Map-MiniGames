# 进入竖直缩圈阶段：安全区保持 7×7，顶界 H 从 y=38 连续平滑下降
scoreboard players set pillar.phase board 4
scoreboard players set pillar.phase.changed board 1
scoreboard players set pillar.vert.h100 board 3800
scoreboard players set pillar.vert.display board 38

# 理论上水平缩圈已缩到 35；若因整数取整仍有剩余轮次，这里补齐到 7×7
execute if score pillar.remove.now board matches ..34 run scoreboard players set pillar.remove.now board 35
function minecraft:pillar/border/update_bounds

title @a[team=pillar] title ["\u00a7c缩圈进入竖直阶段！"]
title @a[team=pillar] subtitle ["\u00a7e顶部边界开始下降，请尽快向下移动！"]
tellraw @a[team=pillar] ["\u00a76顶部边界开始下降！安全高度将从 y=38 逐渐下降到 y=-58。"]
execute as @a[team=pillar] at @s run playsound minecraft:entity.wither.spawn player @s ~ ~ ~ 0.5 1.5 1
