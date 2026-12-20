##
## 兽圈争霸：蓝队获胜
##
execute if score ranch.state state matches 100 run return 0
scoreboard players set ranch.win.red board 0
scoreboard players set ranch.win.blue board 1
scoreboard players set ranch.win.draw board 0
function minecraft:ranch/over/finish
