##
## 洞洞墙：无人可开局时中止并清理
##
schedule clear minecraft:hole/try_reset
schedule clear minecraft:hole/over/tp
scoreboard players set hole.state state 0
function minecraft:hole/cleanup/world
function minecraft:hole/reset_board
execute in minecraft:overworld run forceload remove -735 251 -717 288
function minecraft:hole/cleanup/players
gamemode adventure @a[team=hole,gamemode=spectator]
execute as @a[team=hole,gamemode=!creative] run function minecraft:hole/join
team modify hole friendlyFire false
team modify hole collisionRule never
