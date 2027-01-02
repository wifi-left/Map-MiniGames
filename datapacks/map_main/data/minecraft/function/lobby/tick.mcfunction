function minecraft:lobby/eggs/tick
function minecraft:lobby/menu_opener/tick
function minecraft:lobby/festival/new_year

## Back to the Lobby
effect give @a[team=lobby] resistance 1 127 true
execute as @e[type=tnt,nbt={fuse:80s}] at @s run function minecraft:lobby/tntremove
scoreboard players enable @a hub
scoreboard players enable @a rejoin

tag @a[scores={rejoin=1..}] add REJOINGAME
execute as @a[tag=REJOINGAME] run function lobby/rejoin
scoreboard players reset @a[tag=REJOINGAME] rejoin
tag @a[tag=REJOINGAME] remove REJOINGAME

# 返回大厅：统一打 NEWENTER1 标记后逐个处理（玩家为执行体）
tag @a[scores={hub=1..}] add NEWENTER1
execute as @a[tag=NEWENTER1] in overworld run function minecraft:lobby/hub
# 全局副作用（留在调用方，保证每条只执行一次）
execute if entity @a[tag=NEWENTER1] run function lobby/bossbar_refresh
tag @a[tag=NEWENTER1] remove NEWENTER1
