# 蹴鞠：得分但未结束，清理下一球并回出生点倒计时
function minecraft:ballgame/cuju/cleanup/round
function minecraft:ballgame/cuju/teleport_spawns
gamemode spectator @a[team=ballgame,tag=cuju.player,gamemode=!creative]
scoreboard players set cuju.countdown board 6
scoreboard players set ballgame.state state 3
tellraw @a[team=ballgame] ["\u00a7a下一球将在\u00a7e5s\u00a7a后开始。"]
title @a[team=ballgame] subtitle ["\u00a7e下一球将在\u00a7c5s\u00a7e后开始"]