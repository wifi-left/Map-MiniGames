##
## 采蜜大作战：无人可开局时中止并清理
##
schedule clear minecraft:finder/reset
scoreboard players set finder.state state 0
function minecraft:finder/collect/cleanup/world
function minecraft:finder/collect/cleanup/players
function minecraft:finder/collect/reset_board
execute in minecraft:overworld run forceload remove 148 519 20 661
tag @a remove finder.play
gamemode adventure @a[team=finder,gamemode=spectator]
execute as @a[team=finder,gamemode=!creative] run function minecraft:finder/join
team modify finder friendlyFire false
