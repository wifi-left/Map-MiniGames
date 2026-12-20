##
## 兽圈争霸：强制结算（按当前阶段二存活情况判定：仅一方存活则该方胜，其余平局）
##
execute if score ranch.state state matches 100 run return 0
execute store result score ranch.alive.red board run execute if entity @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.red]
execute store result score ranch.alive.blue board run execute if entity @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.blue]
execute if score ranch.alive.red board matches 1.. if score ranch.alive.blue board matches 0 run return run function minecraft:ranch/over/win_red
execute if score ranch.alive.blue board matches 1.. if score ranch.alive.red board matches 0 run return run function minecraft:ranch/over/win_blue
function minecraft:ranch/over/draw
