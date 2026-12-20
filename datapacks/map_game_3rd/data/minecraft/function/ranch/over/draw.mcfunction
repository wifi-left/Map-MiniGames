##
## 兽圈争霸：平局（同归于尽 / 超时 / 双方均无捕获怪）
##
execute if score ranch.state state matches 100 run return 0
scoreboard players set ranch.win.red board 0
scoreboard players set ranch.win.blue board 0
scoreboard players set ranch.win.draw board 1
function minecraft:ranch/over/finish
