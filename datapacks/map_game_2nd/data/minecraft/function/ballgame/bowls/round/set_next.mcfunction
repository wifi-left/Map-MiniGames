# 本轮结束，5 秒后进入下一轮
tellraw @a[team=ballgame] ["\u00a7a下一轮将在 5 秒后开始。"]
scoreboard players set bowl.pending board 1
scoreboard players set bowl.timer board 100
scoreboard players set bowl.phase board 6
