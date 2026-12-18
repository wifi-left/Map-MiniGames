##
## 方块问答王：把 quizzer.time（tick）换算为显示秒数（向上取整）到 quizzer.time_sec
##
scoreboard players operation quizzer.hud.raw board = quizzer.time board
scoreboard players add quizzer.hud.raw board 19
scoreboard players operation quizzer.time_sec board = quizzer.hud.raw board
scoreboard players operation quizzer.time_sec board /= quizzer.cfg.20 board
