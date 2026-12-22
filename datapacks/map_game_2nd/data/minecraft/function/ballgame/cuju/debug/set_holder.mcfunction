# 蹴鞠调试：把执行者设为持球者
execute unless score ballgame.type board matches 3 run return 0
execute unless score ballgame.state state matches 1..99 run return 0
function minecraft:ballgame/cuju/ball/clear
function minecraft:ballgame/cuju/player/give_ball
tellraw @s ["\u00a7a[调试] 已设置你为持球者"]