# 结束并返回大厅流程（复用 ballgame/over/tp）
scoreboard players set ballgame.state state 100
gamemode spectator @a[team=ballgame,gamemode=!creative]
schedule function minecraft:ballgame/over/tp 5s replace
tag @a[team=ballgame] remove ball.teama
tag @a[team=ballgame] remove ball.teamb
function minecraft:ballgame/bowls/cleanup/all
