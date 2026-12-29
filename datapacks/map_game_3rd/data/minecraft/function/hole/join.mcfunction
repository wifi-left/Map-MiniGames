##
## 洞洞墙：加入等候大厅
## 入口：/function hole/join（或快捷开始「休闲类游戏」/小游戏派对）
##
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"hole",join:"function hole/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0

# 本场对局中的参与者再次执行 join 时不打断本场状态
execute if score hole.state state matches 1..99 if entity @s[tag=hole.play] run return run tellraw @s ["§c洞洞墙对局正在进行中，你已在本场对局中。"]
execute if score hole.state state matches 100 run return run tellraw @s ["§c上一场正在结算，请稍候再加入。"]

team join hole @s
team modify hole friendlyFire false
team modify hole collisionRule never
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," §a加入了",{"bold":true,"color":"aqua","text":" 洞洞墙"}]
title @s title [{"bold":true,"color":"aqua","text":"洞洞墙"}]
title @s subtitle ["穿墙而过，找洞求胜！"]
tellraw @s ["\n ",{"bold":true,"color":"aqua","text":"洞洞墙"},"§6：2 人以上个人混战，在 7×7 小平台上躲开迎面而来的方块墙，站进墙上的洞穿过它！每人 3 条命，撞墙或掉落扣 1 命并回到出生点（1.5 秒保护），生命耗尽淘汰旁观；持续到只剩 1 人或 180 秒上限，按剩余生命排名（同命并列）！\n"]
execute in minecraft:overworld run tp @s -726 -45 312 0 0
execute in minecraft:overworld run spawnpoint @s -726 -45 312 0 0
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
function player:full_health

# 清理本游戏残留标签与计分
tag @s remove hole.play
tag @s remove hole.tobecalc
tag @s remove hole.win
tag @s remove hole.life1
tag @s remove hole.life2
tag @s remove hole.life3
tag @s remove hole.out
tag @s remove hole.hit1
tag @s remove hole.hit2
tag @s remove hole.hit3
scoreboard players reset @s number

# 游戏进行中加入：自动旁观
execute if score hole.state state matches 1..99 run function minecraft:hole/spec
tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
