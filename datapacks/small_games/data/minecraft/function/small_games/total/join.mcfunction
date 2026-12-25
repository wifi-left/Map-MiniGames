##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"total",join:"function small_games/total/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0
# execute if score merchant.minigame state matches 1 run return run function minecraft:small_games/total/spec_failed
# 商贾模式外层进行中：按商贾中途加入规则处理
execute unless score merchant.minigame state matches 1 if score merchant.state state matches 1..99 run return run function minecraft:merchant/spec

title @s title [{"text":"小游戏派对","color":"#009966","bold":true}]
title @s subtitle [{"text":"MiniGames Party","color":"white","bold":false}]

clear @s
execute in overworld run tp @s 286 90 139 0 0
team join wait.total @s
scoreboard players set wait.player tick 0
execute as @a[team=wait.total,gamemode=adventure] run scoreboard players add wait.player tick 1
tellraw @a[team=!wait.total] ["§a§l[MESSAGE] ",{"selector":"@s"},"§7 已加入 ",{"text":"小游戏派对","color":"#009966","bold":true}," §7!"]
tellraw @a[team=wait.total] ["§6 > ",{"selector":"@s"},"§2 已加入。 §b(",{"score":{"objective":"tick","name":"wait.player"},"color":"yellow"}," §ePeople§b)"]
execute in overworld if score gametotal state matches 1.. as @s run function small_games/total/spec

execute as @s[tag=GLOBAL.SPEC] run function player:spec_mode/tip

