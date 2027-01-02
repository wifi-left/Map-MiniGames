# 蹴鞠：开始/继续比赛，生成自由球
# 首次开局没有比赛计时则按时间设置初始化（进球重置保留剩余时间）
execute if score ball.time board matches ..0 run scoreboard players set cuju.timetmp board 60
execute if score ball.time board matches ..0 run scoreboard players operation cuju.timetmp board *= ballgame.time state
execute if score ball.time board matches ..0 run scoreboard players add cuju.timetmp board 1
execute if score ball.time board matches ..0 run scoreboard players operation ball.time board = cuju.timetmp board
scoreboard players set ballgame.state state 1
# 先从旁观回出生点，再切回冒险
function minecraft:ballgame/cuju/teleport_spawns
gamemode adventure @a[team=ballgame,tag=ball.teama]
gamemode adventure @a[team=ballgame,tag=ball.teamb]
function minecraft:ballgame/cuju/ball/clear
execute in overworld positioned 985 -54 -173 run function minecraft:ballgame/cuju/ball/spawn
title @a[team=ballgame] title ["\u00a7a比赛开始！"]
title @a[team=ballgame] subtitle ["\u00a7e触碰场上的自由球获得持弓"]
tellraw @a[team=ballgame] ["\u00a7e中央自由球已出现，先去触碰它！"]
execute as @a[team=ballgame] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1 1