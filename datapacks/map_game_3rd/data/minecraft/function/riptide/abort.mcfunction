##
## 激流回旋：无人可开局时中止并清理
##
schedule clear minecraft:riptide/try_reset
scoreboard players set riptide.state state 0
function minecraft:riptide/cleanup/world
function minecraft:riptide/reset_board
execute in parkourworld run forceload remove 640 -1 643 9
tag @a[team=riptide] remove riptide.in_finish
tag @a[team=riptide] remove riptide.in_cp
tag @a[team=riptide] remove riptide.checkpoint
tag @a[team=riptide] remove riptide.finish
gamemode adventure @a[team=riptide,gamemode=spectator]
execute as @a[team=riptide,gamemode=!creative] run function minecraft:riptide/join
team modify riptide friendlyFire false
team modify riptide collisionRule never
