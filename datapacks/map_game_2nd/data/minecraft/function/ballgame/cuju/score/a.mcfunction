# 蹴鞠：队伍A（蓝队）得分
tellraw @a[team=ballgame] ["\n\u00a79队伍A（蓝队）\u00a7a获得一分！\n"]
title @a[team=ballgame] title ["\u00a79队伍A获得一分！"]
title @a[team=ballgame] subtitle ["\u00a7e当前比分 ",{"score":{"name":"ball.score.a","objective":"board"},"color":"yellow"},"\u00a7e : ",{"score":{"name":"ball.score.b","objective":"board"},"color":"yellow"}]
execute as @a[team=ballgame] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
scoreboard players add ball.score.a board 1
execute if score ball.score.a board >= ballgame.score state run return run function minecraft:ballgame/over/a
return run function minecraft:ballgame/cuju/reset_after_goal