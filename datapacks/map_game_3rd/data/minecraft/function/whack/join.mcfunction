##
## 打地鼠：加入等候大厅
## 入口：/function whack/join（或快捷开始「休闲类游戏」/小游戏派对）
##
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"whack",join:"function whack/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0

# 本场对局中的参与者再次执行 join 时不打断本场状态
execute if score whack.state state matches 1..99 if entity @s[tag=whack.play] run return run tellraw @s ["§c打地鼠对局正在进行中，你已在本场对局中。"]
execute if score whack.state state matches 100 run return run tellraw @s ["§c上一场正在结算，请稍候再加入。"]

team join whack @s
team modify whack friendlyFire false
team modify whack collisionRule never
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," §a加入了",{"bold":true,"color":"aqua","text":" 打地鼠"}]
title @s title [{"bold":true,"color":"aqua","text":"打地鼠"}]
title @s subtitle ["快速反应，抢打地鼠！"]
tellraw @s ["\n ",{"bold":true,"color":"aqua","text":"打地鼠"},"§6：2 人以上抢打公共 4×4 洞口。左键击打冒出的目标：普通地鼠 +1 分、金色地鼠 +2 分，误打炸弹 -1 分（最低 0 分）并冷却 1 秒；目标 2 秒未打自动消失，越到后面出现越快，默认 90 秒按个人总分排名（同分并列）！\n"]
execute in minecraft:overworld run tp @s -452 -45 205 0 0
execute in minecraft:overworld run spawnpoint @s -452 -45 205 0 0
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
function player:full_health

# 清理本游戏残留标签与计分
tag @s remove whack.play
tag @s remove whack.clicker
tag @s remove whack.win
tag @s remove whack.tobecalc

# 游戏进行中加入：自动旁观
execute if score whack.state state matches 1..99 run function minecraft:whack/spec
tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
