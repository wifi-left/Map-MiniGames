##
## 节奏回响：状态 3 播放回响序列（每 rhythm.beat tick 播放一音，随序列长度增长而变慢）
##
scoreboard players remove rhythm.phase board 1
execute if score rhythm.phase board matches ..0 run function minecraft:rhythm/seq/play
