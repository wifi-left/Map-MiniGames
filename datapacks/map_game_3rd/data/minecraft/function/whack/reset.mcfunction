##
## 打地鼠：清理上一场并初始化本场（静态场地，不做 clone）
##
schedule clear minecraft:whack/try_reset
function minecraft:whack/setup
function minecraft:whack/cleanup/world
function minecraft:whack/reset_board

# 清理本游戏队伍残留临时状态（参与者以 whack.cd 0.. 标记，保留 whack.cd）
tag @a[team=whack] remove whack.clicker
tag @a[team=whack] remove whack.win
tag @a[team=whack] remove whack.tobecalc
scoreboard players reset @a[team=whack] number
scoreboard players set whack.pcount board 0
execute as @a[team=whack,scores={whack.cd=0..}] run function minecraft:whack/reset/prepare_player
execute if score whack.pcount board matches ..0 run return run function minecraft:whack/abort

# 非参与者（旁观者）移到旁观位置
execute in minecraft:overworld run tp @a[team=whack,scores={whack.cd=..-1}] -452 -61 191 0 0

# 初始化共享状态
scoreboard players set whack.time board 0
scoreboard players set whack.elapsed board 0
scoreboard players set whack.active board 0
scoreboard players set whack.spawn.timer board 0
scoreboard players operation whack.phase board = whack.cfg.prep_seconds board
scoreboard players set whack.state state 2

title @a[team=whack] title {"bold":true,"color":"aqua","text":"打地鼠"}
title @a[team=whack] subtitle [{"score":{"name":"whack.phase","objective":"board"},"color":"yellow"},{"text":" 秒后开始！","color":"yellow"}]
tellraw @a[team=whack,scores={whack.cd=0..}] ["\n ",{"bold":true,"color":"aqua","text":"打地鼠"},"§6：左键击打冒出的目标，普通地鼠 +1 分、金色地鼠 +2 分，误打炸弹 -1 分（最低 0 分）并冷却 1 秒；目标 2 秒未打自动消失，越到后面出现越快，按个人总分排名（同分并列）！\n"]
