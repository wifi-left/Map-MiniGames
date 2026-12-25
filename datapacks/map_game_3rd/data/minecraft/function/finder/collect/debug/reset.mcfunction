##
## 采蜜大作战：强制清场并返回等候大厅
##
schedule clear minecraft:finder/reset
schedule clear minecraft:finder/collect/over/tp
scoreboard players set finder.state state 0
function minecraft:finder/collect/cleanup/world
function minecraft:finder/collect/cleanup/players
function minecraft:finder/collect/reset_board
function minecraft:finder/collect/nodes/reset_all
execute in minecraft:overworld run forceload remove 148 519 20 661
team modify finder friendlyFire false
tellraw @s ["§a[采蜜大作战调试] 已清场并重置。"]
execute as @a[team=finder,gamemode=!creative] run function minecraft:finder/join
