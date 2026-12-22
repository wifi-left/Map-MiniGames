##
## 掉落：无人可开局时中止并清理
##
schedule clear minecraft:platform_drop/try_reset
scoreboard players set platform_drop.state state 0
function minecraft:platform_drop/cleanup/world
function minecraft:platform_drop/reset_board
scoreboard players set platform_drop.next_color board 1
execute in minecraft:overworld run forceload remove -383 349 -351 381
tag @a remove platform_drop.play
gamemode adventure @a[team=platform_drop,gamemode=spectator]
execute as @a[team=platform_drop,gamemode=!creative] run function minecraft:platform_drop/join
team modify platform_drop friendlyFire false
team modify platform_drop collisionRule never
