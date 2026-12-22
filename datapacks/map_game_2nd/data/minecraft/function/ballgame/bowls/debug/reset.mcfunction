# 调试：重置整场并返回等待大厅
function minecraft:ballgame/bowls/cleanup/all
scoreboard players set ballgame.state state 0
scoreboard players set bowl.phase board 0
execute as @a[team=ballgame,gamemode=!creative] run function minecraft:ballgame/join
