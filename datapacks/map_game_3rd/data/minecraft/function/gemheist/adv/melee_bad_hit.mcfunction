advancement revoke @s only gemheist/melee_bad_hit
execute unless score gemheist.state state matches 3..99 run return 0
execute unless entity @s[team=gemheist.red,gamemode=adventure,tag=!gemheist.carry,tag=!gemheist.dead] unless entity @s[team=gemheist.blue,gamemode=adventure,tag=!gemheist.carry,tag=!gemheist.dead] unless entity @s[team=gemheist.yellow,gamemode=adventure,tag=!gemheist.carry,tag=!gemheist.dead] unless entity @s[team=gemheist.green,gamemode=adventure,tag=!gemheist.carry,tag=!gemheist.dead] run return 0
# title @s title [""]
title @s actionbar ["\u00a7c你需要蓄力攻击。否则无法造成伤害！"]