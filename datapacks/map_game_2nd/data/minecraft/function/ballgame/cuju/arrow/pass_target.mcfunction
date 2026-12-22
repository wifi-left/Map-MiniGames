# 蹴鞠：墙/界外传球接球（执行者=接球玩家）
function minecraft:ballgame/cuju/player/give_ball
tellraw @a[team=ballgame] ["\u00a7e球出界，传给 ",{"selector":"@s"},"！"]
title @s actionbar ["\u00a7a你接到了界外传球！"]
execute at @s run playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2 1