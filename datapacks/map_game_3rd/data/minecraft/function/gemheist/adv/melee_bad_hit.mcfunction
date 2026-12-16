advancement revoke @s only gemheist/melee_bad_hit
execute unless score gemheist.state state matches 3..99 run return 0
execute unless entity @s[tag=gemheist.play,gamemode=adventure,tag=!gemheist.carry,tag=!gemheist.dead] run return 0
# title @s title [""]
title @s actionbar ["\u00a7c你需要蓄力攻击。否则无法造成伤害！"]