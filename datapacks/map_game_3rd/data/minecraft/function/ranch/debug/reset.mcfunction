##
## 兽圈争霸：强制清场重置并返回等候大厅
##
scoreboard players set ranch.state state 0
schedule clear minecraft:ranch/try_reset
schedule clear minecraft:ranch/over/tp
function minecraft:ranch/cleanup/all_entities
execute in minecraft:overworld run forceload remove -575 529 -502 633
function minecraft:ranch/cleanup/players
scoreboard players set ranch.time board 0
scoreboard players set ranch.phase board 0
scoreboard players set ranch.captured.red board 0
scoreboard players set ranch.captured.blue board 0
scoreboard players set ranch.alive.red board 0
scoreboard players set ranch.alive.blue board 0
scoreboard players set ranch.spawn.t board 0
scoreboard players set ranch.provoke.t board 0
scoreboard players set ranch.player_count board 0
scoreboard players set ranch.win.red board 0
scoreboard players set ranch.win.blue board 0
scoreboard players set ranch.win.draw board 0
team modify ranch friendlyFire false
team modify ranch collisionRule never
team modify ranch.red friendlyFire false
team modify ranch.red collisionRule never
team modify ranch.blue friendlyFire false
team modify ranch.blue collisionRule never
execute as @a[team=ranch,gamemode=!creative] run function minecraft:ranch/join
execute as @a[team=ranch.red,gamemode=!creative] run function minecraft:ranch/join
execute as @a[team=ranch.blue,gamemode=!creative] run function minecraft:ranch/join
tellraw @a[team=ranch] ["§a[兽圈争霸] 已强制清场重置并返回等候大厅。"]
