##
## 洞洞墙：调试清场重置并返回等候大厅
##
schedule clear minecraft:hole/try_reset
schedule clear minecraft:hole/over/tp
scoreboard players set hole.state state 0
function minecraft:hole/cleanup/world
function minecraft:hole/cleanup/players
function minecraft:hole/reset_board
execute in minecraft:overworld run forceload remove -735 251 -717 288
team modify hole friendlyFire false
team modify hole collisionRule never
tellraw @s ["§a[洞洞墙调试] 已清场并重置。"]
execute as @a[team=hole,gamemode=!creative] run function minecraft:hole/join
