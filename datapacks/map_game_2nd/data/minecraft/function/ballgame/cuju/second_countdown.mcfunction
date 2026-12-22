# 蹴鞠：发球/进球后的 5 秒倒计时
scoreboard players remove cuju.countdown board 1
execute if score cuju.countdown board matches ..0 run return run function minecraft:ballgame/cuju/start_play
title @a[team=ballgame] actionbar ["\u00a76蹴鞠 \u00a78| \u00a7e下一球将在 \u00a7c",{"score":{"name":"cuju.countdown","objective":"board"},"color":"red"},"\u00a7es 后开始 \u00a78| \u00a79[A/蓝] ",{"score":{"name":"ball.score.a","objective":"board"},"color":"yellow"},"\u00a7e : ",{"score":{"name":"ball.score.b","objective":"board"},"color":"yellow"},"\u00a7c[B/红]"]