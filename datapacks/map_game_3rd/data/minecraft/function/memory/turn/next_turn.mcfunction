##
## 记忆配对：绑定下一位并进入回合间过渡（默认 3 秒），无人可上场则整场结算
##
execute unless score memory.state state matches 2..5 run return 0
function minecraft:memory/turn/bind_next
execute if score memory.turn.ok board matches 0 run return run function minecraft:memory/over/over
scoreboard players set memory.state state 3
scoreboard players operation memory.phase board = memory.cfg.transition_seconds board

title @a[team=memory] title [{"text":"下一位：","color":"gold"},{"selector":"@a[team=memory,tag=memory.current,limit=1]","color":"yellow"}]
title @a[team=memory] subtitle [{"text":"每人 ","color":"yellow"},{"score":{"name":"memory.rounds","objective":"board"},"color":"aqua"},{"text":" 轮 | 翻牌限时 ","color":"yellow"},{"score":{"name":"memory.limit","objective":"board"},"color":"red"},{"text":" 秒","color":"yellow"}]
tellraw @a[team=memory] ["§e下一位：",{"selector":"@a[team=memory,tag=memory.current,limit=1]"},"§e，请准备！"]
execute as @a[team=memory,tag=memory.current] at @s run playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 1 1 1
