##
## 记忆配对：加入等候大厅
## 入口：/function memory/join（或快捷开始「单多人休闲类游戏」/小游戏派对）
##
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"memory",join:"function memory/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0

# 本场对局中的参与者再次执行 join 时不打断本场状态
execute if score memory.state state matches 1..99 if entity @s[tag=memory.play] run return run tellraw @s ["§c记忆配对对局正在进行中，你已在本场对局中。"]
execute if score memory.state state matches 100 run return run tellraw @s ["§c上一场正在结算，请稍候再加入。"]

team join memory @s
team modify memory friendlyFire false
team modify memory collisionRule never
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," §a加入了",{"bold":true,"color":"aqua","text":" 记忆配对"}]
title @s title [{"bold":true,"color":"aqua","text":"记忆配对"}]
title @s subtitle ["记住牌面，配对所有卡牌！"]
tellraw @s ["\n ",{"bold":true,"color":"aqua","text":"记忆配对"},"§6：1 人起，玩家按顺序轮流上场，每人进行 ",{"score":{"name":"memory.rounds","objective":"board"}},"§6 轮。每轮先亮牌 3 秒再盖牌，限时 ",{"score":{"name":"memory.limit","objective":"board"}},"§6 秒右键点击两张牌配对：配对成功 +1 分并移除，答错 -1 分（最低 0 分）并冷却 2 秒；按累计总分排名（同分并列）！\n"]
execute in minecraft:overworld run tp @s -452 -45 245 0 0
execute in minecraft:overworld run spawnpoint @s -452 -45 245 0 0
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
function player:full_health

# 清理本游戏残留标签与计分
tag @s remove memory.play
tag @s remove memory.clicker
tag @s remove memory.win
tag @s remove memory.tobecalc
tag @s remove memory.current
tag @s remove memory.cycle
tag @s remove memory.hasleft
tag @s remove memory.left.1
tag @s remove memory.left.2
tag @s remove memory.left.3

# 游戏进行中加入：自动旁观
execute if score memory.state state matches 1..99 run function minecraft:memory/spec
tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
