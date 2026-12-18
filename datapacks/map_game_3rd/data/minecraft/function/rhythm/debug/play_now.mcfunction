##
## 节奏回响：调试——从头播放当前 rhythm:state seq（供 force_seq / set_len 复用）
##
# 先确保处于第 1 轮之后，并同步存活玩家到达轮次
execute if score rhythm.round_no board matches ..0 run scoreboard players set rhythm.round_no board 1
tag @a[tag=rhythm.play] remove rhythm.passed
execute as @a[team=rhythm,tag=rhythm.alive] run scoreboard players operation @s rhythm.reached = rhythm.round_no board
execute as @a[team=rhythm,tag=rhythm.alive] run function minecraft:rhythm/state/entry_snapshot

# 重置输入进度并刷新 expect
scoreboard players set @a[team=rhythm,tag=rhythm.alive] rhythm.progress 0
execute as @a[team=rhythm,tag=rhythm.alive] run function minecraft:rhythm/seq/refresh_expect

# 清理掉落物并恢复 8 件音符物品
function minecraft:rhythm/item/kill_drops
execute as @a[team=rhythm,tag=rhythm.alive,gamemode=adventure] run function minecraft:rhythm/item/give

# 按当前长度计算本轮播放间隔（随序列长度增长）
scoreboard players operation rhythm.beat board = rhythm.len board
scoreboard players operation rhythm.beat board -= rhythm.cfg.min_len board
execute if score rhythm.beat board matches ..0 run scoreboard players set rhythm.beat board 0
scoreboard players operation rhythm.beat board *= rhythm.cfg.beat_step board
scoreboard players operation rhythm.beat board += rhythm.cfg.beat board

# 播放指针归零，进入播放阶段（状态 3）；调试重播不等待标题停留
title @a[team=rhythm] clear
scoreboard players set rhythm.playidx board 0
scoreboard players set rhythm.next board 0
scoreboard players set rhythm.state state 3
scoreboard players operation rhythm.phase board = rhythm.beat board
