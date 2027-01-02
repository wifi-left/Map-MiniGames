##
## 掉落：清理上一场并初始化本场（静态场地，不做 clone）
##
schedule clear minecraft:platform_drop/try_reset
function minecraft:platform_drop/setup
function minecraft:platform_drop/cleanup/world
function minecraft:platform_drop/reset_board

# 清理本游戏队伍残留临时标签与计分（参与者以 platform_drop.color 1..16 标记，保留颜色）
tag @a[team=platform_drop] remove platform_drop.rank.cur
tag @a[team=platform_drop] remove platform_drop.disp.done
tag @a[team=platform_drop] remove platform_drop.disp.pick
scoreboard players reset @a[team=platform_drop] platform_drop.score
scoreboard players reset @a[team=platform_drop] platform_drop.rank
scoreboard players reset @a[team=platform_drop] platform_drop.spawn

# 统计参与本场的玩家并初始化；无人则中止
scoreboard players set platform_drop.pcount board 0
execute as @a[team=platform_drop,scores={platform_drop.color=1..16}] run function minecraft:platform_drop/reset/prepare_player
execute if score platform_drop.pcount board matches ..0 run return run function minecraft:platform_drop/abort

# 非参与者（旁观者）移到旁观位置
execute in minecraft:overworld run tp @a[team=platform_drop,scores={platform_drop.color=..0}] -367 10 365 0 90

# 初始化共享状态
scoreboard players set platform_drop.time board 0
scoreboard players set platform_drop.converted board 0
scoreboard players operation platform_drop.phase board = platform_drop.cfg.prep_seconds board
scoreboard players set platform_drop.state state 2

title @a[team=platform_drop] title {"bold":true,"color":"aqua","text":"掉落"}
title @a[team=platform_drop] subtitle [{"score":{"name":"platform_drop.phase","objective":"board"},"color":"yellow"},{"text":" 秒后开始！","color":"yellow"}]
tellraw @a[team=platform_drop,scores={platform_drop.color=1..16}] ["\n ",{"bold":true,"color":"aqua","text":"掉落"},"§6：5 秒后从顶部出生点自由跳下，落入水格得 1 分并染色；落入方块/已染色羊毛/池外不加分并立即回顶。\n"]
