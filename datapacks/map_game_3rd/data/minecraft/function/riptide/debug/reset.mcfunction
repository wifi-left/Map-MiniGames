##
## 激流回旋：调试清场重置并返回等候大厅
##
schedule clear minecraft:riptide/try_reset
schedule clear minecraft:riptide/over/tp
scoreboard players set riptide.state state 0
function minecraft:riptide/cleanup/world
function minecraft:riptide/cleanup/players
function minecraft:riptide/reset_board
execute in parkourworld run forceload remove 640 -1 643 9
team modify riptide friendlyFire false
team modify riptide collisionRule never
tellraw @s ["§a[激流回旋调试] 已清场并重置。"]
execute as @a[team=riptide,gamemode=!creative] run function minecraft:riptide/join
