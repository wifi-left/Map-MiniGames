##
## 洞洞墙：清理上一场并初始化本场（静态场地，不做 clone）
##
schedule clear minecraft:hole/try_reset
function minecraft:hole/setup
function minecraft:hole/cleanup/world
function minecraft:hole/reset_board

# 清理本游戏队伍残留临时状态（保留 start 打上的 hole.play）
tag @a[team=hole] remove hole.tobecalc
tag @a[team=hole] remove hole.win
tag @a[team=hole] remove hole.out
tag @a[team=hole] remove hole.hit1
tag @a[team=hole] remove hole.hit2
tag @a[team=hole] remove hole.hit3
scoreboard players reset @a[team=hole] number
scoreboard players set hole.pcount board 0
execute as @a[tag=hole.play] run function minecraft:hole/reset/prepare_player
execute if score hole.pcount board < hole.cfg.min_players board run return run function minecraft:hole/abort

# 全员（含旁观者）集合在玩家/旁观位置
execute in minecraft:overworld run tp @a[team=hole] -726 -53 279 180 0

# 初始化共享状态
scoreboard players set hole.time board 0
scoreboard players set hole.elapsed board 0
scoreboard players set hole.alive board 0
scoreboard players set hole.round board 0
scoreboard players operation hole.phase board = hole.cfg.prep_seconds board
scoreboard players set hole.state state 2

title @a[team=hole] title {"bold":true,"color":"aqua","text":"洞洞墙"}
title @a[team=hole] subtitle [{"score":{"name":"hole.phase","objective":"board"},"color":"yellow"},{"text":" 秒后开始！","color":"yellow"}]
tellraw @a[tag=hole.play] ["\n ",{"bold":true,"color":"aqua","text":"洞洞墙"},"§6：每轮出现一面 7×5 方块墙横穿平台，站进墙上的洞穿过去！撞墙或掉落扣 1 命并回到出生点（1.5 秒保护），生命耗尽淘汰；只剩 1 人或 180 秒结束时按剩余生命排名（同命并列）！\n"]
