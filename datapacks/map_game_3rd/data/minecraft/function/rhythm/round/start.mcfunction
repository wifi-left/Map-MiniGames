##
## 节奏回响：开始新一轮（准备倒计时结束或上一轮结果展示结束）
## 生成随机序列、设置轮次/长度、刷新存活玩家状态并进入播放阶段
##
execute if score rhythm.state state matches 100 run return 0
execute unless score rhythm.state state matches 2 unless score rhythm.state state matches 6 run return 0
execute unless entity @a[team=rhythm,tag=rhythm.alive] run return run function minecraft:rhythm/over/over

# 轮次与长度：首轮取 min_len；后续轮次 +1、长度 +1（封顶 max_len）
execute if score rhythm.round_no board matches 0 run scoreboard players operation rhythm.len board = rhythm.cfg.min_len board
execute if score rhythm.round_no board matches 1.. run scoreboard players add rhythm.round_no board 1
execute if score rhythm.round_no board matches 2.. run scoreboard players add rhythm.len board 1
execute if score rhythm.round_no board matches 2.. if score rhythm.len board > rhythm.cfg.max_len board run scoreboard players operation rhythm.len board = rhythm.cfg.max_len board
execute if score rhythm.round_no board matches 0 run scoreboard players set rhythm.round_no board 1

# 清理本轮临时标签（passed 通过本轮；failed 本轮新淘汰，均只保留当轮）
tag @a[tag=rhythm.play] remove rhythm.passed
tag @a[tag=rhythm.play] remove rhythm.failed

# 为存活玩家更新到达轮次并同步档案
execute as @a[team=rhythm,tag=rhythm.alive] run scoreboard players operation @s rhythm.reached = rhythm.round_no board
execute as @a[team=rhythm,tag=rhythm.alive] run function minecraft:rhythm/state/entry_snapshot

# 随机生成本轮序列：50% 概率选用预制旋律（8 音模板循环适配长度），否则每个音符独立 1..8 随机
scoreboard players set rhythm.gen.melody_mode board 0
execute store result score rhythm.gen.mode_roll board run random value 0..99
execute if score rhythm.gen.mode_roll board matches ..49 run function minecraft:rhythm/seq/choose_melody
data modify storage rhythm:state seq set value []
scoreboard players set rhythm.gen.i board 0
function minecraft:rhythm/seq/gen

# 重置存活玩家输入进度并刷新首个待输入音符
scoreboard players set @a[team=rhythm,tag=rhythm.alive] rhythm.progress 0
execute as @a[team=rhythm,tag=rhythm.alive] run function minecraft:rhythm/seq/refresh_expect

# 确保快捷栏 0..7 的 8 件音符物品
execute as @a[team=rhythm,tag=rhythm.alive,gamemode=adventure] run function minecraft:rhythm/item/give

# 本轮播放间隔随序列长度增长：beat = base + max(0, len - min_len) * step
scoreboard players operation rhythm.beat board = rhythm.len board
scoreboard players operation rhythm.beat board -= rhythm.cfg.min_len board
execute if score rhythm.beat board matches ..0 run scoreboard players set rhythm.beat board 0
scoreboard players operation rhythm.beat board *= rhythm.cfg.beat_step board
scoreboard players operation rhythm.beat board += rhythm.cfg.beat board

# 进入播放阶段（状态 3）：先显示“第 N 轮”标题并额外等待 title_wait；首音播放时清除标题
scoreboard players set rhythm.playidx board 0
scoreboard players set rhythm.state state 3
scoreboard players operation rhythm.phase board = rhythm.beat board
scoreboard players operation rhythm.phase board += rhythm.cfg.title_wait board

# 显示“第 N 轮 / X 音”提示
title @a[team=rhythm] clear
title @a[team=rhythm] title [{"text":"第 ","color":"gold"},{"score":{"name":"rhythm.round_no","objective":"board"},"color":"gold"},{"text":" 轮","color":"gold"}]
title @a[team=rhythm] subtitle [{"text":"回响序列长度 ","color":"yellow"},{"score":{"name":"rhythm.len","objective":"board"},"color":"yellow"},{"text":" 音","color":"yellow"}]
execute as @a[team=rhythm,tag=rhythm.alive] run tellraw @s [{"text":"§6第 "},{"score":{"name":"rhythm.round_no","objective":"board"}},{"text":" 轮 / "},{"score":{"name":"rhythm.len","objective":"board"}},{"text":" 音 §7— 请倾听回响序列"}]
execute as @a[team=rhythm,tag=rhythm.alive] at @s run playsound block.note_block.chime player @s ~ ~ ~ 1 1.2 1
