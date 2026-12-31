##
## 节日游戏：无人可开局/人数不足时中止并清理
##
schedule clear minecraft:festival/try_reset
schedule clear minecraft:festival/over/tp
scoreboard players set festival.state state 0
function minecraft:festival/cleanup/world
function minecraft:festival/reset_board
execute in minecraft:overworld run forceload remove 1 -401 53 -349
function minecraft:festival/cleanup/players
gamemode adventure @a[team=festival,gamemode=spectator]
execute as @a[team=festival,gamemode=!creative] run function minecraft:festival/join
team modify festival friendlyFire false
team modify festival collisionRule never
