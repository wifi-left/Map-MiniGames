##
## 节奏回响：本轮结果展示结束，进入下一轮或整场结算
##
execute if score rhythm.state state matches 100 run return 0
execute unless score rhythm.state state matches 6 run return 0
execute if score rhythm.next board matches 1 run return run function minecraft:rhythm/round/start
function minecraft:rhythm/over/over
