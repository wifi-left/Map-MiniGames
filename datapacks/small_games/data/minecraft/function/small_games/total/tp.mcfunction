##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
schedule clear small_games/total/wur/startgame/a
schedule clear small_games/total/wur/startgame/b
function minecraft:small_games/total/vote/reset_all
data modify block 321 90 152 front_text.messages[2] set value {text:"暂无",color:"yellow",bold:true}
data modify block 323 90 152 front_text.messages[2] set value {text:"暂无",color:"blue",bold:true}
tag @a remove total.rank.pool
tag @a remove total.rank.found
tag @a remove total.rank.1
tag @a remove total.rank.2
tag @a remove total.rank.3
tag @a remove total.rank.4
tag @a remove total.rank.5
scoreboard players set gametotal state 0
# gamemode survival @a[tag=play.total]
execute as @a[tag=play.total] in overworld run gamemode adventure @s
execute as @a[tag=play.total] in overworld run function small_games/total/join
scoreboard players reset @a[tag=play.total] merchant.coin
tag @a[tag=play.total] remove play.total

scoreboard objectives setdisplay sidebar.team.black score
