# 蹴鞠调试：在初始点生成自由球
execute unless score ballgame.type board matches 3 run return 0
execute unless score ballgame.state state matches 1..99 run return 0
function minecraft:ballgame/cuju/ball/clear
execute in overworld positioned 985 -54 -173 run function minecraft:ballgame/cuju/ball/spawn
tellraw @s ["\u00a7a[调试] 已在初始点生成自由球"]