##
## 记忆配对：无人可开局时中止并清理
##
schedule clear minecraft:memory/try_reset
scoreboard players set memory.state state 0
function minecraft:memory/cleanup/world
function minecraft:memory/reset_board
execute in minecraft:overworld run forceload remove -458 232 -446 251
function minecraft:memory/cleanup/players
# 结束删除本游戏临时计分项
scoreboard objectives remove memory.sel
scoreboard objectives remove memory.cd
gamemode adventure @a[team=memory,gamemode=spectator]
execute as @a[team=memory,gamemode=!creative] run function minecraft:memory/join
team modify memory friendlyFire false
team modify memory collisionRule never
