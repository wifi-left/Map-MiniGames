##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
scoreboard players reset @s leave
execute as @s at @s run tellraw @a[tag=bw.player] [{"selector":"@s"},"§7 重新加入了游戏。"]
scoreboard players set #bw.rejoin.success temp 0
tag @s[team=bw.blue] add bw.rejoin
tag @s[team=bw.red] add bw.rejoin
tag @s[team=bw.green] add bw.rejoin
tag @s[team=bw.yellow] add bw.rejoin
tag @s[team=bw.orange] add bw.rejoin
tag @s[team=bw.black] add bw.rejoin
tag @s[team=bw.white] add bw.rejoin
tag @s[team=bw.pink] add bw.rejoin
execute if entity @s[tag=bw.rejoin] run scoreboard players set #bw.rejoin.success temp 1
execute as @s[tag=bw.rejoin] run tellraw @s ["\n§7   本次游戏仍然有效，您已加入游戏！\n   §7您可以使用 §6/trigger hub§7返回大厅\n"]
execute as @s[tag=!bw.rejoin] run tellraw @s ["\n§c   本次游戏仍有效，但无法确认您的队伍！您无法进入游戏\n"]
# execute as @s[team=] run tellraw @s ["\n\u00a77   本次游戏仍然有效，您已加入游戏！\n   \u00a77您可以使用 \u00a76/trigger hub\u00a77返回大厅\n"]
execute as @s[tag=bw.rejoin] at @s run function bedwars/during/player/died
execute as @s[tag=bw.rejoin,tag=bw.fhing] run scoreboard players set @s[tag=bw.fhing] player.board 11
tag @a remove bw.rejoin
# 返回值：1 = 确认队伍并重连成功；fail = 无法确认队伍（交回大厅进图流程）
execute if score #bw.rejoin.success temp matches 0 run return fail
return 1
