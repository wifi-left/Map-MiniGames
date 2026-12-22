##
## 幽匿潜行：调试清场重置并返回等候大厅
##
schedule clear minecraft:sculk/try_reset
schedule clear minecraft:sculk/over/tp
scoreboard players set sculk.state state 0
function minecraft:sculk/cleanup/world
function minecraft:sculk/cleanup/players
function minecraft:sculk/shrieker/reset
function minecraft:sculk/reset_board
execute in minecraft:overworld run forceload remove -410 186 -325 337
team modify sculk friendlyFire false
team modify sculk collisionRule never
tellraw @s ["§a[幽匿潜行调试] 已清场并重置。"]
execute as @a[team=sculk,gamemode=!creative] run function minecraft:sculk/join
