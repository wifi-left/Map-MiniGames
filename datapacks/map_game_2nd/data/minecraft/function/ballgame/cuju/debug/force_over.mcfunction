# 蹴鞠调试：按当前比分强制结束比赛
execute unless score ballgame.type board matches 3 run return 0
function minecraft:ballgame/actions/football/calc_win