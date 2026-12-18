##
## 节奏回响：状态 6 本轮结果展示倒计时
##
scoreboard players remove rhythm.phase board 1
execute if score rhythm.phase board matches ..0 run function minecraft:rhythm/round/next
