##
## 阳光守卫战：准备/战斗阶段的每秒公共逻辑（保护、被动资源、快捷栏补齐、清理孤儿实体）
##

# 玩家持续增益与保护（跳跃提升 III = amplifier 2，速度 VI = amplifier 5；玩家无敌不死亡）
effect give @a[team=sunward,gamemode=adventure] minecraft:resistance 5 25 true
effect give @a[team=sunward,gamemode=adventure] minecraft:jump_boost 5 2 true
effect give @a[team=sunward,gamemode=adventure] minecraft:speed 5 5 true
effect give @a[team=sunward,gamemode=adventure] minecraft:saturation 5 25 true

# 双方资源被动增长：防守方与进攻方均为 +N/秒
scoreboard players operation sunward.sun state += sunward.cfg.income board
scoreboard players operation sunward.corrupt state += sunward.cfg.income board

# 快捷栏选择物品补齐（防止误用/丢弃后无法操作）
execute as @a[team=sunward,tag=sunward.def,gamemode=adventure] run function minecraft:sunward/items/ensure_def
execute as @a[team=sunward,tag=sunward.atk,gamemode=adventure] run function minecraft:sunward/items/ensure_atk

# 清理玩家误丢物品与误用实体（仅限场地与参与者附近，避免影响其他区域）
execute in minecraft:overworld run kill @e[type=item,x=-677,y=-49,z=31,dx=58,dy=30,dz=110]
execute in minecraft:overworld run kill @e[type=item,x=-646,y=-42,z=14,distance=..12]
execute as @a[team=sunward,gamemode=adventure] at @s run kill @e[type=item,distance=..8]
execute in minecraft:overworld run kill @e[type=snowball,x=-677,y=-49,z=31,dx=58,dy=30,dz=110]
execute in minecraft:overworld run kill @e[type=egg,x=-677,y=-49,z=31,dx=58,dy=30,dz=110]
execute in minecraft:overworld run kill @e[type=arrow,x=-677,y=-49,z=31,dx=58,dy=30,dz=110]
execute in minecraft:overworld run kill @e[type=fireball,x=-677,y=-49,z=31,dx=58,dy=30,dz=110]
execute in minecraft:overworld run kill @e[type=zombie,tag=!sunward.zombie,x=-677,y=-49,z=31,dx=58,dy=30,dz=110]
execute in minecraft:overworld run kill @e[type=husk,tag=!sunward.zombie,x=-677,y=-49,z=31,dx=58,dy=30,dz=110]
execute in minecraft:overworld run kill @e[type=slime,x=-677,y=-49,z=31,dx=58,dy=30,dz=110]
execute in minecraft:overworld run kill @e[type=magma_cube,x=-677,y=-49,z=31,dx=58,dy=30,dz=110]
