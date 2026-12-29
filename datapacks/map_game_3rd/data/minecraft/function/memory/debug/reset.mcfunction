##
## 记忆配对：调试清场重置并返回等候大厅
##
schedule clear minecraft:memory/try_reset
schedule clear minecraft:memory/over/tp
scoreboard players set memory.state state 0
function minecraft:memory/cleanup/world
function minecraft:memory/cleanup/players
function minecraft:memory/reset_board
scoreboard objectives remove memory.sel
scoreboard objectives remove memory.cd
execute in minecraft:overworld run forceload remove -458 232 -446 251
team modify memory friendlyFire false
team modify memory collisionRule never
tellraw @s ["§a[记忆配对调试] 已清场并重置。"]
execute as @a[team=memory,gamemode=!creative] run function minecraft:memory/join
