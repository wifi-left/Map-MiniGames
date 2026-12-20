##
## 兽圈争霸：阶段二结束判定
##
execute unless score ranch.state state matches 4 run return 0
function minecraft:ranch/phase2/refresh_alive
execute if score ranch.alive.red board matches 0 if score ranch.alive.blue board matches 0 run return run function minecraft:ranch/over/draw
execute if score ranch.alive.red board matches 0 if score ranch.alive.blue board matches 1.. run return run function minecraft:ranch/over/win_blue
execute if score ranch.alive.blue board matches 0 if score ranch.alive.red board matches 1.. run return run function minecraft:ranch/over/win_red
execute if score ranch.time board matches ..0 run return run function minecraft:ranch/over/draw
