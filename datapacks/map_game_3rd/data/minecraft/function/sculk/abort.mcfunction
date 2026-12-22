##
## 幽匿潜行：无人可开局时中止并清理
##
schedule clear minecraft:sculk/try_reset
scoreboard players set sculk.state state 0
function minecraft:sculk/cleanup/world
function minecraft:sculk/reset_board
execute in minecraft:overworld run forceload remove -410 186 -325 337
tag @a remove sculk.play
gamemode adventure @a[team=sculk,gamemode=spectator]
execute as @a[team=sculk,gamemode=!creative] run function minecraft:sculk/join
