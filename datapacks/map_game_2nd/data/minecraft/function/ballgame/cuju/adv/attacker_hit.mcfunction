# 蹴鞠：玩家近战命中另一名参赛者
advancement revoke @s only cuju/attacker_hit
execute unless score ballgame.type board matches 3 run return 0
execute unless score ballgame.state state matches 1 run return 0
execute unless entity @s[team=ballgame,gamemode=adventure,tag=cuju.player] run return 0
tag @s add cuju.hit.atk