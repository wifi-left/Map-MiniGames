##
## 激流回旋：清理上一场并初始化本场（静态场地，不做 clone）
##
schedule clear minecraft:riptide/try_reset
function minecraft:riptide/setup
function minecraft:riptide/cleanup/world
function minecraft:riptide/reset_board

# 清理参与者残留临时标签与进度
tag @a[team=riptide] remove riptide.in_finish
tag @a[team=riptide] remove riptide.in_cp
tag @a[team=riptide] remove riptide.checkpoint
tag @a[team=riptide] remove riptide.finish
scoreboard players set @a[team=riptide] number 0

# 统计参与者；无人则中止
scoreboard players set riptide.pcount board 0
execute as @a[team=riptide] run scoreboard players add riptide.pcount board 1
execute if score riptide.pcount board matches ..0 run return run function minecraft:riptide/abort

# 所有队员传送到起点（旁观者同起点旁观位），参与者以旁观等待准备倒计时
execute in parkourworld run tp @a[team=riptide] 641 -46 4 -90 0
execute in parkourworld run gamemode spectator @a[team=riptide]

# 恢复起点玻璃等待围墙（cleanup/world 已执行；保证重复调用也安全）
execute in parkourworld run fill 640 -41 -1 640 -47 9 glass replace air
execute in parkourworld run fill 643 -47 9 643 -41 -1 glass replace air

scoreboard players operation riptide.prep board = riptide.cfg.prep board
scoreboard players set riptide.state state 2
title @a[team=riptide] title {"bold":true,"color":"aqua","text":"激流回旋"}
title @a[team=riptide] subtitle [{"score":{"name":"riptide.prep","objective":"board"},"color":"yellow"},{"text":" 秒后开始！","color":"yellow"}]
tellraw @a[team=riptide] ["\n ",{"bold":true,"color":"aqua","text":"激流回旋"},"§6：准备结束后同时出发！先到检查点区域，再回到起点/终点区域计 1 圈。\n"]
