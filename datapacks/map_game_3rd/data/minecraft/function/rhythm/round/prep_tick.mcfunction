##
## 节奏回响：状态 4 播放后准备倒计时
##
scoreboard players remove rhythm.phase board 1
execute if score rhythm.phase board matches ..0 run function minecraft:rhythm/input/start
