title @a[team=jumpice] title ["\u00a76游戏结束!"]
title @a[team=jumpice] subtitle ["\u00a7e你将在\u00a7c5s\u00a7e后传送"]
# 第一
tellraw @a ["§a[I] ",{bold:true,color:"aqua",text:"踩踩冰大作战"}," §a: §b游戏结束！"]
execute as @a[team=jumpice,gamemode=adventure] run tellraw @a ["§e获胜者：",{"selector":"@s"}]
execute as @a[team=jumpice,gamemode=adventure] run title @a[team=jumpice] subtitle ["§e获胜者：",{"selector":"@s"}]
execute as @a[team=jumpice,gamemode=adventure] run function minecraft:small_games/total/win_score {score:3}
execute as @a[team=jumpice,gamemode=adventure] run title @s title ["\u00a76你赢了！"]

tellraw @a[team=jumpice] ["\u00a7e你将在\u00a7c5s\u00a7e后传送"]
gamemode spectator @a[gamemode=adventure,team=jumpice]
function minecraft:jumpice/over/all