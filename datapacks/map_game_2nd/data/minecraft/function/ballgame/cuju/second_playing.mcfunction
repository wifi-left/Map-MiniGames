# 蹴鞠：比赛计时与 HUD
scoreboard players remove ball.time board 1
execute if score ball.time board matches ..0 run return run function minecraft:ballgame/cuju/timeout
title @a[team=ballgame] actionbar ["\u00a76蹴鞠 \u00a78| \u00a79[A/蓝] ",{"score":{"name":"ball.score.a","objective":"board"},"color":"yellow"},"\u00a7e : ",{"score":{"name":"ball.score.b","objective":"board"},"color":"yellow"},"\u00a7c[B/红] \u00a78| \u00a7e倒计时：",{"score":{"name":"ball.time","objective":"board"},"color":"aqua"},"\u00a7bs \u00a78| \u00a7b持球者：",{"selector":"@a[team=ballgame,tag=cuju.holder,tag=!cuju.shooter,limit=1]"}]