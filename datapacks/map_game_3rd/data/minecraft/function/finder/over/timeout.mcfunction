title @a[team=finder] title ["\u00a7c游戏结束"]
title @a[team=finder] subtitle ["\u00a7f倒计时结束"]

scoreboard players set finder.state state 100
# 先给本场参与者打临时计算标记，再转旁观（排除等待/旁观者与已离开队伍的玩家）
tag @a[team=finder,gamemode=adventure,tag=!GLOBAL.SPEC] add finder.tobecalc
gamemode spectator @a[gamemode=adventure,team=finder]
title @a[team=finder] title ["\u00a76游戏结束!"]
title @a[team=finder] subtitle ["\u00a7e你将在\u00a7c5s\u00a7e后传送"]
# 第一
function minecraft:finder/calc/highest
tellraw @a ["§a[I] ",{"text":"彩蛋猎人","color":"aqua","bold":true}," §a: §b游戏结束！"]
execute if entity @a[tag=finder.win] run tellraw @a ["§e获胜者：",{"selector":"@a[team=finder,tag=finder.win]"}]
tag @a[tag=finder.win] remove finder.tobecalc
execute if entity @a[tag=finder.win] run tellraw @a[team=finder] ["\u00a76 - 第一名：",{"selector":"@a[team=finder,tag=finder.win]"},{text:" (",color:green,extra:["",{score:{name:"finder.max",objective:board},color:"light_purple"},"个彩蛋)"]}]
execute as @a[tag=finder.win] run title @s title ["\u00a7a你获得了第一名！"]
execute as @a[tag=finder.win] run function minecraft:small_games/total/win_score {score:5}
tag @a[tag=finder.win] remove finder.win
# 第二
function minecraft:finder/calc/highest
execute if entity @a[tag=finder.win] run tellraw @a[team=finder] ["\u00a76 - 第二名：",{"selector":"@a[team=finder,tag=finder.win]"},{text:" (",color:green,extra:["",{score:{name:"finder.max",objective:board},color:"light_purple"},"个彩蛋)"]}]
tag @a[tag=finder.win] remove finder.tobecalc
execute as @a[tag=finder.win] run function minecraft:small_games/total/win_score {score:4}
execute as @a[tag=finder.win] run title @s title ["\u00a7b你获得了第二名！"]
tag @a[tag=finder.win] remove finder.win
# 第三
function minecraft:finder/calc/highest
execute if entity @a[tag=finder.win] run tellraw @a[team=finder] ["\u00a76 - 第三名：",{"selector":"@a[team=finder,tag=finder.win]"},{text:" (",color:green,extra:["",{score:{name:"finder.max",objective:board},color:"light_purple"},"个彩蛋)"]}]
tag @a[tag=finder.win] remove finder.tobecalc
execute as @a[tag=finder.win] run function minecraft:small_games/total/win_score {score:3}
execute as @a[tag=finder.win] run title @s title ["\u00a7d你获得了第三名！"]
tag @a[tag=finder.win] remove finder.win
function minecraft:finder/calc/highest
execute if entity @a[tag=finder.win] run tellraw @a[team=finder] ["\u00a76 - 第四名：",{"selector":"@a[team=finder,tag=finder.win]"},{text:" (",color:green,extra:["",{score:{name:"finder.max",objective:board},color:"light_purple"},"个彩蛋)"]}]
tag @a[tag=finder.win] remove finder.tobecalc
execute as @a[tag=finder.win] run function minecraft:small_games/total/win_score {score:2}
execute as @a[tag=finder.win] run title @s title ["\u00a7f你获得了第四名！"]
tag @a[tag=finder.win] remove finder.win
function minecraft:finder/calc/highest
execute if entity @a[tag=finder.win] run tellraw @a[team=finder] ["\u00a76 - 第五名：",{"selector":"@a[team=finder,tag=finder.win]"},{text:" (",color:green,extra:["",{score:{name:"finder.max",objective:board},color:"light_purple"},"个彩蛋)"]}]
tag @a[tag=finder.win] remove finder.tobecalc
execute as @a[tag=finder.win] run function minecraft:small_games/total/win_score {score:1}
execute as @a[tag=finder.win] run title @s title ["\u00a77你获得了第五名！"]
tag @a[tag=finder.win] remove finder.win

tag @a[team=finder] remove finder.tobecalc
tag @a[team=finder] remove finder.win

tellraw @a[team=finder] ["\u00a7e你将在\u00a7c5s\u00a7e后传送"]

function minecraft:finder/over/all