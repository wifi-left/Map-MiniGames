##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
scoreboard players set bw.state state 0

tag @a[tag=bw.player] remove bw.player
tag @a[team=bw.blue] add bw.player
tag @a[team=bw.green] add bw.player
tag @a[team=bw.yellow] add bw.player
tag @a[team=bw.red] add bw.player
tag @a[team=bw.orange] add bw.player
tag @a[team=bw.black] add bw.player
tag @a[team=bw.white] add bw.player
tag @a[team=bw.pink] add bw.player
tag @a[team=bw.wait] add bw.player

gamemode adventure @a[tag=bw.player]
execute if entity @a[tag=bw.player,tag=play.total] run function minecraft:small_games/total/next_game_trigger

execute as @a[tag=bw.player] run function minecraft:bedwars/message/join
scoreboard players reset * bw.info
scoreboard players set §c bw.info 7
scoreboard players set §r欢迎游玩Bedwars！ bw.info 6
scoreboard players set §r bw.info 5
scoreboard players set §eAuthor§b:§awifi_left bw.info 3
scoreboard players set §r游戏需要至少2人 bw.info 4
scoreboard players set §d bw.info 2
scoreboard players set §eBedwars@MiniGame bw.info 1

bossbar set minigames:bedwars value 1
bossbar set minigames:bedwars max 1
bossbar set minigames:bedwars players
bossbar set minigames:bedwars visible false

title @a[tag=bw.player] reset

