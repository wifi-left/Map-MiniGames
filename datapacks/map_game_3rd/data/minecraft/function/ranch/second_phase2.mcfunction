##
## 兽圈争霸：阶段二每秒倒计时与 HUD
##
scoreboard players remove ranch.time board 1
function minecraft:ranch/display/phase2
execute if score ranch.time board matches ..0 run function minecraft:ranch/phase2/check_over
