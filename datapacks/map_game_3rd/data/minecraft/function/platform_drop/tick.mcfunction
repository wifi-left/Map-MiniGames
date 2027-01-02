##
## 掉落：每 tick 逻辑（由 map_main/main 在 platform_drop.state 1.. 时调用）
##
execute unless score platform_drop.state state matches 1..100 run return 0

# 准备/对局阶段无参与者（全员离场）：直接结算
execute if score platform_drop.state state matches 2..99 unless entity @a[team=platform_drop,scores={platform_drop.color=1..16}] run return run function minecraft:platform_drop/over/over

# 仅对局进行中（状态 3..99）执行落点判定
execute unless score platform_drop.state state matches 3..99 run return 0

# 活动区域内（低于出生点平台）进入判定：落入水格得分，否则已落地失败并立即传回顶部
execute as @a[team=platform_drop,scores={platform_drop.color=1..16},gamemode=adventure] at @s if entity @s[x=-383,y=-60,z=349,dx=32,dy=70,dz=32] run function minecraft:platform_drop/play/resolve

# 兜底：掉出活动范围下方直接传回顶部（失败不加分）
execute as @a[team=platform_drop,scores={platform_drop.color=1..16},gamemode=adventure] at @s if entity @s[y=-80,dy=20] run function minecraft:platform_drop/play/return

# 441 个水格全部被转化：提前结束
execute if score platform_drop.converted board >= platform_drop.cfg.total_cells board run function minecraft:platform_drop/over/over
