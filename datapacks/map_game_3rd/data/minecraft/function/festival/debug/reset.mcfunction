##
## 节日游戏：调试清场重置并返回等候大厅（保留模式与时长档位设置）
##
schedule clear minecraft:festival/try_reset
schedule clear minecraft:festival/over/tp
scoreboard players set festival.state state 0
function minecraft:festival/cleanup/world
function minecraft:festival/cleanup/players
function minecraft:festival/reset_board
execute in minecraft:overworld run forceload remove 1 -401 53 -349
team modify festival friendlyFire false
team modify festival collisionRule never
tellraw @s ["§a[节日游戏调试] 已清场并重置。"]
execute as @a[team=festival,gamemode=!creative] run function minecraft:festival/join
