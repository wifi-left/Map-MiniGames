##
## 阳光守卫战：加入等候大厅
## 入口：/function sunward/join（或快捷开始「休闲类游戏」/小游戏派对）
##
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"sunward",join:"function sunward/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0

# 本场对局中的参与者再次执行 join 时不打断本场状态
execute if score sunward.state state matches 1..99 if entity @s[tag=sunward.play] run return run tellraw @s ["§c阳光守卫战对局正在进行中，你已在本场对局中。"]
execute if score sunward.state state matches 100 run return run tellraw @s ["§c上一场正在结算，请稍候再加入。"]

team join sunward @s
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," \u00a7a加入了",{bold:true,color:"aqua",text:"阳光守卫战"}]
title @s title [{bold:true,color:"aqua",text:"阳光守卫战"}]
title @s subtitle ["守护核心 · 召唤僵尸 · 攻防互换！"]
tellraw @s ["\n ",{bold:true,color:"aqua",text:"阳光守卫战"},"§6：2 队进行 2 轮攻防互换的休闲塔防。防守方用「阳光」在空置金矿塔位放置/升级装置保护核心；进攻方用「腐化能量」在 3 个绿宝石召唤区召唤 8 种僵尸沿路线推进。每轮先 15 秒准备（单位冻结）再战斗（默认 4 分钟）；两轮后比较各队防守轮核心剩余血量，高者获胜！\n"]
execute in minecraft:overworld run tp @s -646 -42 14 0 0
execute in minecraft:overworld run spawnpoint @s -646 -42 14 0 0
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1

# 清理本游戏残留标签/计分/物品
tag @s remove sunward.play
tag @s remove sunward.red
tag @s remove sunward.blue
tag @s remove sunward.def
tag @s remove sunward.atk
tag @s remove sunward.clicker
scoreboard players reset @s sunward.sel
scoreboard players reset @s sunward.trigger
clear @s
effect clear @s
function player:full_health

# 对局进行中加入：自动旁观
execute if score sunward.state state matches 1..99 run function minecraft:sunward/spec
tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
