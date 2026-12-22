# 蹴鞠调试：强制队伍B（红队）得 1 分
execute unless score ballgame.type board matches 3 run return 0
execute unless score ballgame.state state matches 1..99 run return 0
function minecraft:ballgame/cuju/score/b