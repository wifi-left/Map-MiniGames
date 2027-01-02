##
## 记忆配对：亮牌结束，盖牌并开始限时配对（state=5）
##
execute unless score memory.state state matches 4 run return 0
# 亮牌阶段残留的右键点击不带入配对阶段
execute in minecraft:overworld as @e[type=interaction,tag=memory.card] run data remove entity @s interaction
scoreboard players set memory.state state 5
scoreboard players operation memory.time board = memory.limit board
function minecraft:memory/board/cover_all

title @a[team=memory] title {"color":"gold","bold":true,"text":"开始配对吧！"}
title @a[team=memory] subtitle [{"text":"限时 ","color":"yellow"},{"score":{"name":"memory.limit","objective":"board"},"color":"red"},{"text":" 秒","color":"yellow"}]
execute as @a[team=memory,tag=memory.current] at @s run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.2
