##
## 打地鼠：无人可开局时中止并清理
##
schedule clear minecraft:whack/try_reset
scoreboard players set whack.state state 0
function minecraft:whack/cleanup/world
function minecraft:whack/reset_board
execute in minecraft:overworld run forceload remove -471 185 -433 223
function minecraft:whack/cleanup/players
# 结束删除本游戏临时计分项
scoreboard objectives remove whack.cd
gamemode adventure @a[team=whack,gamemode=spectator]
execute as @a[team=whack,gamemode=!creative] run function minecraft:whack/join
team modify whack friendlyFire false
team modify whack collisionRule never
