##
## 方块问答王：加入等候大厅
##
# 组队统一 API：多人游戏“仅队长可进入 + 队长进入时自动把队员一起拉进来”
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"quizzer",join:"function quizzer/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0

# 本场对局中的参与者再次执行 join 时不打断本场状态
execute if score quizzer.state state matches 1..99 if entity @s[team=quizzer,scores={quizzer.idx=0..}] run return run tellraw @s ["§c方块问答王对局正在进行中，你已在本场对局中。"]
execute if score quizzer.state state matches 1 if entity @s[team=quizzer,gamemode=adventure] run return run tellraw @s ["§c方块问答王对局正在进行中，你已在本场对局中。"]

team join quizzer @s
team modify quizzer friendlyFire false
team modify quizzer collisionRule never
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," §a加入了",{bold:true,color:"gold",text:"方块问答王"}]
title @s title [{bold:true,color:"gold",text:"方块问答王"}]
title @s subtitle ["知识抢答 · 手快者胜！"]
tellraw @s ["\n ",{bold:true,color:"gold",text:"方块问答王"},"§6：同场同时抢答 Minecraft 原版知识、本地图设定以及人工智能相关知识！每题 15 秒，用快捷栏第 2/4/6/8 格的四件彩色回答物品右键提交 A/B/C/D；答对按剩余时间得 1~5 分，答错或超时 0 分，全员答完或超时后公布答案进入下一题，全部结束后按总分排名！\n"]
execute in minecraft:overworld run tp @s -452 -45 420 0 0
execute in minecraft:overworld run spawnpoint @s -452 -45 420 0 0

execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
function player:full_health

# 清理可能的残留标签、计分与回答物品
function minecraft:quizzer/item/clear_self
tag @s remove quizzer.answered
scoreboard players reset @s quizzer.idx
scoreboard players reset @s quizzer.total
scoreboard players reset @s quizzer.ans
scoreboard players reset @s quizzer.qscore
scoreboard players reset @s quizzer.rank

# 游戏进行中加入：自动旁观
execute if score quizzer.state state matches 1..99 run function minecraft:quizzer/spec
tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
