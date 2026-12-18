##
## 节奏回响：播放序列当前指针对应的音符并推进播放指针
##
# 首音播放前清除第 N 轮大标题，避免遮挡音符粒子
execute if score rhythm.playidx board matches 0 run title @a[team=rhythm] clear
data modify storage rhythm:temp seq_read set value {idx:0}
execute store result storage rhythm:temp seq_read.idx int 1 run scoreboard players get rhythm.playidx board
function minecraft:rhythm/seq/play_current with storage rhythm:temp seq_read
scoreboard players add rhythm.playidx board 1
execute if score rhythm.playidx board >= rhythm.len board run return run function minecraft:rhythm/seq/play_done
scoreboard players operation rhythm.phase board = rhythm.beat board
