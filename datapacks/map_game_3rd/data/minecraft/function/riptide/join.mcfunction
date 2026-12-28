##
## 激流回旋：加入等候大厅
## 入口：/function riptide/join（或快捷开始「单多人休闲类游戏」/小游戏派对）
##
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"riptide",join:"function riptide/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0

# 本场对局中的参与者再次执行 join 时不打断本场状态
execute if score riptide.state state matches 1..99 if entity @s[team=riptide] run return run tellraw @s ["§c激流回旋对局正在进行中，你已在本场对局中。"]
execute if score riptide.state state matches 100 run return run tellraw @s ["§c上一场正在结算，请稍候再加入。"]

team join riptide @s
team modify riptide friendlyFire false
team modify riptide collisionRule never
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," §a加入了",{"bold":true,"color":"aqua","text":" 激流回旋"}]
title @s title [{"bold":true,"color":"aqua","text":"激流回旋"}]
title @s subtitle ["环形水道 · 激流冲刺竞速！"]
tellraw @s ["\n ",{"bold":true,"color":"aqua","text":"激流回旋"},"§6：通过检查点，抵达终点！\n"]
execute in parkourworld run tp @s 642.0 -41 -108.0 0 0
execute in parkourworld run spawnpoint @s 642 -41 -108 0 0
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
function player:full_health

# 清理本游戏残留标签、计分与进度
tag @s remove riptide.in_finish
tag @s remove riptide.in_cp
tag @s remove riptide.checkpoint
tag @s remove riptide.finish
scoreboard players reset @s number
advancement revoke @s only minecraft:riptide/use_reset

# 对局进行中加入：自动旁观
execute if score riptide.state state matches 1..99 run function minecraft:riptide/spec
tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
