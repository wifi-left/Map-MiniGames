scoreboard players set pigfight.time tick -1
scoreboard players set pigfight.time board 360
scoreboard players set pigfight.state state 3

team modify pigfight friendlyFire true
title @a[team=pigfight] subtitle "\u00a7a游戏开始！"
title @a[team=pigfight] title "\u00a7cFight!"
title @a[team=pigfight] actionbar ""
execute as @a[team=pigfight] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 2 1
