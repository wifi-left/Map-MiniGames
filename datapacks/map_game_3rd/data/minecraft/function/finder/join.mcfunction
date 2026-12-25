##
## 收集类游戏：加入等候大厅（按 finder.mode 分支：0 彩蛋猎人、1 采蜜大作战）
## 入口：/function finder/join（或快捷开始「收集类游戏」/小游戏派对）
##
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"finder",join:"function finder/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0

team join finder @s
team modify finder friendlyFire false
gamemode adventure @s[gamemode=spectator]
gamemode adventure @s[gamemode=survival]
tellraw @a [{"selector":"@s"}," §a加入了",{"bold":true,"color":"aqua","text":" 收集类游戏"}]
title @s title [{"bold":true,"color":"aqua","text":"收集类游戏"}]
title @s subtitle ["收集物品类型的游戏"]
tellraw @s ["\n ",{"bold":true,"color":"aqua","text":"收集类游戏"},"§6：收集物品类型的游戏。\n"]
execute in overworld run tp @s 74 -8 571 0 0
xp set @s 0 levels
xp set @s 0 points
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
tag @s remove finder.play
tag @s remove finder.dead
tag @s remove finder.clicker
tag @s remove finder.click.ok
tag @s remove finder.hit.atk
tag @s remove finder.hit.vic
tag @s remove finder.hit.choose
scoreboard players reset @s finder.score
scoreboard players reset @s finder.rank
scoreboard players reset @s finder.respawn
advancement revoke @s only finder/collect/harvest_bottle
advancement revoke @s only finder/collect/harvest_shears
advancement revoke @s only finder/collect/bee_sting
advancement revoke @s only finder/collect/pvp_hit
advancement revoke @s only finder/collect/pvp_hurt
execute if score finder.state state matches 1.. run function minecraft:finder/spec
execute as @s[tag=GLOBAL.SPEC] run function player:spec_mode/tip

function player:full_health