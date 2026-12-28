##
## 抢尾巴：调试清场重置并返回等候大厅
##
schedule clear minecraft:tail_tag/try_reset
schedule clear minecraft:tail_tag/over/tp
scoreboard players set tail_tag.state state 0
function minecraft:tail_tag/cleanup/world
function minecraft:tail_tag/cleanup/players
function minecraft:tail_tag/reset_board
execute in minecraft:overworld run forceload remove 1 -340 53 -288
team modify tail_tag friendlyFire false
team modify tail_tag collisionRule never
tellraw @s ["§a[抢尾巴调试] 已清场并重置。"]
execute as @a[team=tail_tag,gamemode=!creative] run function minecraft:tail_tag/join
