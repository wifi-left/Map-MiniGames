# 超时平局：所有仍存活的玩家并列第一
execute if score pigfight.state state matches 100 run return 0
title @a[team=pigfight] title ["\u00a76游戏结束!"]
title @a[team=pigfight] subtitle ["\u00a7a平局"]
tellraw @a ["§a[I] ",{bold:true,color:"aqua",text:"骑兵大作战"}," §e时间到，平局！"]
execute if entity @a[team=pigfight,gamemode=adventure] run tellraw @a ["§e平局玩家：",{"selector":"@a[team=pigfight,gamemode=adventure]"}]
execute as @a[team=pigfight,gamemode=adventure] run title @s title ["\u00a7a平局"]
execute as @a[team=pigfight,gamemode=adventure] run function minecraft:small_games/total/win_score {score:5}
function minecraft:pigfight/over/all
