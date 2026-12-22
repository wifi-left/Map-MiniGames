# 蹴鞠调试：整场清理并返回等待大厅（与正式流程隔离）
execute unless score ballgame.type board matches 3 run return 0
function minecraft:ballgame/cuju/cleanup/all
scoreboard players set ballgame.state state 0
execute as @a[team=ballgame,gamemode=!creative] run function minecraft:ballgame/join