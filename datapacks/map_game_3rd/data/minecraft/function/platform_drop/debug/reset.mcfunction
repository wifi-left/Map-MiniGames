##
## 掉落：调试清场重置并返回等候大厅
##
schedule clear minecraft:platform_drop/try_reset
schedule clear minecraft:platform_drop/over/tp
scoreboard players set platform_drop.state state 0
function minecraft:platform_drop/cleanup/world
function minecraft:platform_drop/cleanup/players
function minecraft:platform_drop/reset_board
scoreboard players set platform_drop.next_color board 1
execute in minecraft:overworld run forceload remove -383 349 -351 381
team modify platform_drop friendlyFire false
team modify platform_drop collisionRule never
tellraw @s ["§a[掉落调试] 已清场并重置。"]
execute as @a[team=platform_drop,gamemode=!creative] run function minecraft:platform_drop/join
