function minecraft:blaze/during/tag_blaze_players
# 离场/掉线玩家清理先于据点/陷阱/弹幕刷新，避免其遗留放置物再作用一次
function minecraft:blaze/owner/tick
execute if score blaze.state state matches 2..10 run function minecraft:blaze/point
execute if score blaze.state state matches 1..11 if score blaze.time board matches 1.. run scoreboard players remove blaze.time board 1
execute if score blaze.state state matches 1.. if score blaze.time board matches 0 run function minecraft:blaze/during/timeout
execute if score blaze.state state matches 2..10 if score blaze.mode board matches 1 if score blaze.time board matches 1.. as @a[tag=blaze.player] run function minecraft:blaze/title_actionbar_normal

execute if score blaze.state state matches 2..10 if score blaze.mode board matches 1 if score blaze.time board matches 1.. if score blaze.special state matches 2 run function minecraft:blaze/during/time_reset_chest

execute if score blaze.state state matches 2..10 if score blaze.mode board matches 3 if score blaze.time board matches 1.. as @a[tag=blaze.player] run function minecraft:blaze/title_actionbar_normal
execute if score blaze.state state matches 2..10 if score blaze.mode board matches 2 if score blaze.time board matches 1.. as @a[tag=blaze.player] run function minecraft:blaze/title_actionbar_pvp


execute if score blaze.state state matches 2..10 run function minecraft:blaze/during/timewarning
execute if score blaze.state state matches 1 run function minecraft:blaze/during/timewarning_waiting
execute if score blaze.state state matches 11 run function minecraft:blaze/during/timewarning_waiting_2
execute if score blaze.state state matches 2..10 run function minecraft:blaze/during/detect
spawnpoint @a[team=blaze.wait] 61 76 369 0 0
spawnpoint @a[team=blaze.team.a] 61 76 369 0 0
spawnpoint @a[team=blaze.team.b] 61 76 369 0 0

execute if score blaze.state state matches 2..10 run scoreboard players add @a[team=blaze.team.a,gamemode=adventure] blaze.coin 1
execute if score blaze.state state matches 2..10 run scoreboard players add @a[team=blaze.team.b,gamemode=adventure] blaze.coin 1

execute if score blaze.state state matches 2..10 as @a[tag=blaze.player,gamemode=adventure] at @s run function minecraft:blaze/check_stucked

execute if score blaze.special state matches 3 if score blaze.state state matches 1..10 run function minecraft:blaze/dm/second
# 放置物方块若已被破坏则移除对应 marker
execute as @e[type=marker,tag=blaze.place.barricade] at @s unless block ~ ~ ~ oak_planks run kill @s
execute as @e[type=marker,tag=blaze.place.trap] at @s unless block ~ ~ ~ cobweb run kill @s
# 减速陷阱：对范围内敌方玩家施加减速
execute if score blaze.state state matches 2..10 as @e[type=marker,tag=blaze.place.trap,tag=blaze.place.a] at @s run effect give @a[team=blaze.team.b,distance=..2,gamemode=adventure] slowness 3 1 true
execute if score blaze.state state matches 2..10 as @e[type=marker,tag=blaze.place.trap,tag=blaze.place.b] at @s run effect give @a[team=blaze.team.a,distance=..2,gamemode=adventure] slowness 3 1 true
execute if score blaze.state state matches 2..10 as @e[type=marker,tag=blaze.place.trap] at @s run particle minecraft:smoke ~ ~0.4 ~ 0.2 0.2 0.2 0.01 2 normal