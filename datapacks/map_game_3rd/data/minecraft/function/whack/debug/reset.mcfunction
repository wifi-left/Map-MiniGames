##
## 打地鼠：调试清场重置并返回等候大厅
##
schedule clear minecraft:whack/try_reset
schedule clear minecraft:whack/over/tp
scoreboard players set whack.state state 0
function minecraft:whack/cleanup/world
function minecraft:whack/cleanup/players
function minecraft:whack/reset_board
scoreboard objectives remove whack.cd
execute in minecraft:overworld run forceload remove -471 185 -433 223
team modify whack friendlyFire false
team modify whack collisionRule never
tellraw @s ["§a[打地鼠调试] 已清场并重置。"]
execute as @a[team=whack,gamemode=!creative] run function minecraft:whack/join
