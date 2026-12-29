##
## 记忆配对：清理上一场并初始化本场（静态场地，不做 clone）
##
schedule clear minecraft:memory/try_reset
function minecraft:memory/setup
function minecraft:memory/cleanup/world
function minecraft:memory/reset_board

# 清理本游戏队伍残留临时标签（保留 start 打上的 memory.play）
tag @a[team=memory] remove memory.clicker
tag @a[team=memory] remove memory.win
tag @a[team=memory] remove memory.tobecalc
tag @a[team=memory] remove memory.current
tag @a[team=memory] remove memory.cycle
tag @a[team=memory] remove memory.hasleft
tag @a[team=memory] remove memory.left.1
tag @a[team=memory] remove memory.left.2
tag @a[team=memory] remove memory.left.3
scoreboard players reset @a[team=memory] number
scoreboard players set memory.pcount board 0
execute as @a[tag=memory.play] run function minecraft:memory/reset/prepare_player
execute if score memory.pcount board matches ..0 run return run function minecraft:memory/abort

# 非参与者（旁观者）移到旁观位置
execute in minecraft:overworld run tp @a[team=memory,tag=!memory.play] -452 -61 232 0 0

# 创建本场翻牌板实体与盖牌（准备阶段先盖牌）
function minecraft:memory/board/create
function minecraft:memory/board/cover_all

# 初始化共享状态
scoreboard players set memory.time board 0
scoreboard players set memory.round board 0
scoreboard players set memory.pairs_left board 8
scoreboard players set memory.turn.ok board 0
scoreboard players operation memory.phase board = memory.cfg.prep_seconds board
scoreboard players set memory.state state 2

title @a[team=memory] title {"bold":true,"color":"aqua","text":"记忆配对"}
title @a[team=memory] subtitle [{"score":{"name":"memory.phase","objective":"board"},"color":"yellow"},{"text":" 秒后开始！","color":"yellow"}]
tellraw @a[tag=memory.play] ["\n ",{"bold":true,"color":"aqua","text":"记忆配对"},"§6：1 人起，玩家按顺序轮流上场，每人进行 ",{"score":{"name":"memory.rounds","objective":"board"}},"§6 轮。每轮先亮牌 3 秒再盖牌，限时 ",{"score":{"name":"memory.limit","objective":"board"}},"§6 秒右键点击两张牌配对：配对成功 +1 分并移除，答错 -1 分（最低 0 分）并冷却 2 秒；按累计总分排名（同分并列）！\n"]
