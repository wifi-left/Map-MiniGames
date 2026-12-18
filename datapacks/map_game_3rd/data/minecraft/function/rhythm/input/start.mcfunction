##
## 节奏回响：播放后准备结束，进入复现阶段（状态 5）
## 计算本轮限时并重置存活玩家输入进度
##
execute unless score rhythm.state state matches 4 run return 0

# 本轮限时 = max(min_input, 当前长度 * input_per_note)
scoreboard players operation rhythm.limit board = rhythm.len board
scoreboard players operation rhythm.limit board *= rhythm.cfg.input_per_note board
execute if score rhythm.limit board < rhythm.cfg.min_input board run scoreboard players operation rhythm.limit board = rhythm.cfg.min_input board

# 保存原始限时并设置当前倒计时
scoreboard players operation rhythm.phase board = rhythm.limit board
scoreboard players set rhythm.state state 5

# 重置存活玩家输入状态
tag @a[team=rhythm,tag=rhythm.alive] remove rhythm.passed
scoreboard players set @a[team=rhythm,tag=rhythm.alive] rhythm.progress 0
execute as @a[team=rhythm,tag=rhythm.alive] run function minecraft:rhythm/seq/refresh_expect

# 提示开始复现（进入新阶段先清理残留标题）
title @a[team=rhythm] clear
title @a[team=rhythm] title {text:"开始复现！",color:"green",bold:true}
title @a[team=rhythm] subtitle {text:"按顺序用 Q 丢弃快捷栏 1-8 音符物品",color:"yellow"}
execute as @a[team=rhythm,tag=rhythm.alive] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1.4 1
