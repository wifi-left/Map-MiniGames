##
## 掉落：清理上一场并初始化本场（静态场地，不做 clone）
##
schedule clear minecraft:platform_drop/try_reset
function minecraft:platform_drop/setup
function minecraft:platform_drop/cleanup/world
function minecraft:platform_drop/reset_board

# 清理本游戏队伍残留临时标签与计分（保留 start 打上的 platform_drop.play）
tag @a[team=platform_drop] remove platform_drop.rank.cur
tag @a[team=platform_drop] remove platform_drop.disp.done
tag @a[team=platform_drop] remove platform_drop.disp.pick
scoreboard players reset @a[team=platform_drop] platform_drop.score
scoreboard players reset @a[team=platform_drop] platform_drop.rank
scoreboard players reset @a[team=platform_drop] platform_drop.spawn

# 确保参与者都有合法颜色（正常由 join 分配）
execute as @a[tag=platform_drop.play] unless score @s platform_drop.color matches 1..16 run function minecraft:platform_drop/color/assign_join

# 统计参与本场的玩家并初始化；无人则中止
scoreboard players set platform_drop.pcount board 0
execute as @a[tag=platform_drop.play] run function minecraft:platform_drop/reset/prepare_player
execute if score platform_drop.pcount board matches ..0 run return run function minecraft:platform_drop/abort

# 非参与者（旁观者）移到旁观位置
execute in minecraft:overworld run tp @a[team=platform_drop,tag=!platform_drop.play] -367 10 365 0 90

# 初始化共享状态
scoreboard players set platform_drop.time board 0
scoreboard players set platform_drop.converted board 0
scoreboard players operation platform_drop.phase board = platform_drop.cfg.prep_seconds board
scoreboard players set platform_drop.state state 2

title @a[team=platform_drop] title {"bold":true,"color":"aqua","text":"掉落"}
title @a[team=platform_drop] subtitle [{"score":{"name":"platform_drop.phase","objective":"board"},"color":"yellow"},{"text":" 秒后开始！","color":"yellow"}]
tellraw @a[tag=platform_drop.play] ["\n ",{"bold":true,"color":"aqua","text":"掉落"},"§6：5 秒后从顶部出生点自由跳下，落入水格得 1 分并染色；落入方块/已染色羊毛/池外不加分并立即回顶。\n"]
