# 蹴鞠：每秒逻辑（状态 3=发球/进球倒计时，1=比赛中）
execute unless score ballgame.type board matches 3 run return 0
execute unless score ballgame.state state matches 1..99 run return 0
# 对局中任一队无人则结算（准备倒计时期间参赛者是旁观模式，跳过）
execute if score ballgame.state state matches 1 run function minecraft:ballgame/typesecond/football_testfor
execute unless score ballgame.state state matches 1..99 run return 0
execute if score ballgame.state state matches 3 run function minecraft:ballgame/cuju/second_countdown
execute if score ballgame.state state matches 1 run function minecraft:ballgame/cuju/second_playing
effect give @a[tag=cuju.holder,gamemode=adventure] glowing 1 0 true
