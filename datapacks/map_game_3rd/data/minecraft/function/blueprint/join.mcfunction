##
## 蓝图筑造：加入等候大厅
## 入口：/function blueprint/join（或快捷开始「休闲类游戏」/小游戏派对）
##
# 本场对局中的参与者再次执行 join 时不打断本场状态
execute if score blueprint.state state matches 1..100 if entity @s[tag=blueprint.session] run return run tellraw @s ["§c蓝图筑造对局正在进行中，你已在本场对局中。"]

team join blueprint @s
team modify blueprint friendlyFire false
team modify blueprint collisionRule never
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," §a加入了",{bold:true,color:"gold",text:"蓝图筑造"}]
title @s title [{bold:true,color:"gold",text:"蓝图筑造"}]
title @s subtitle ["看样板 · 快速复刻！"]
tellraw @s ["\n ",{bold:true,color:"gold",text:"蓝图筑造"},"§6：照着参考区的 7×7×7 样板，在旁边的建造区逐格复刻！每完成一张立即自动换下一张，按完成数排名（同分比完成最后一张的波次内用时）。快捷栏提供混凝土（自动补满）、冒险模式可自由放置拆除；默认每波 120 秒，点击开始告示牌即可开始，超过 16 人会分波次轮流上场。\n"]
execute in minecraft:overworld run tp @s -503 -45 288 0 0
execute in minecraft:overworld run spawnpoint @s -503 -45 288 0 0
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
function player:full_health

# 清理本游戏残留标签、计分项与材料
clear @s *[custom_data~{blueprint_block:1}]
tag @s remove blueprint.session
tag @s remove blueprint.wave
tag @s remove blueprint.queued
tag @s remove blueprint.played
tag @s remove blueprint.pick
tag @s remove blueprint.dc.found
tag @s remove blueprint.selftag
scoreboard players reset @s blueprint.idx
scoreboard players reset @s blueprint.slot
scoreboard players reset @s blueprint.done
scoreboard players reset @s blueprint.time
scoreboard players reset @s blueprint.sample
scoreboard players reset @s blueprint.rank
scoreboard players reset @s blueprint.q

# 游戏进行中加入：直接排入下一波等待队列并旁观
execute if score blueprint.state state matches 1..99 run function blueprint/queue/add
execute if score blueprint.state state matches 100 run function blueprint/join_final

tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
