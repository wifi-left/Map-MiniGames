##
## 掉落：加入等候大厅
## 入口：/function platform_drop/join（或快捷开始「休闲类游戏」/小游戏派对）
##
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"platform_drop",join:"function platform_drop/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0

# 本场对局中的参与者再次执行 join 时不打断本场状态
execute if score platform_drop.state state matches 1..99 if entity @s[tag=platform_drop.play] run return run tellraw @s ["§c掉落对局正在进行中，你已在本场对局中。"]
execute if score platform_drop.state state matches 100 run return run tellraw @s ["§c上一场正在结算，请稍候再加入。"]

team join platform_drop @s
team modify platform_drop friendlyFire false
team modify platform_drop collisionRule never
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," §a加入了",{"bold":true,"color":"aqua","text":" 掉落"}]
title @s title [{"bold":true,"color":"aqua","text":"掉落"}]
title @s subtitle ["跳下去 · 占水格！"]
tellraw @s ["\n ",{"bold":true,"color":"aqua","text":"掉落"},"§6：从顶部 8 个出生点自由跳下，落入水格得 1 分并把水格染成你的颜色；落入方块/已有羊毛/池外不加分并立即传回顶部。限时内个人得分最高者获胜！\n"]
execute in minecraft:overworld run tp @s -367 21 365 0 0
execute in minecraft:overworld run spawnpoint @s -367 21 365 0 0
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
item replace entity @s armor.head with air
effect clear @s
function player:full_health

# 清理本游戏残留标签与计分
tag @s remove platform_drop.play
tag @s remove platform_drop.rank.cur
tag @s remove platform_drop.disp.done
tag @s remove platform_drop.disp.pick
scoreboard players reset @s platform_drop.score
scoreboard players reset @s platform_drop.rank
scoreboard players reset @s platform_drop.spawn
scoreboard players reset @s platform_drop.color

# 分配颜色与头饰
function minecraft:platform_drop/color/assign_join

# 游戏进行中加入：自动旁观
execute if score platform_drop.state state matches 1..99 run function minecraft:platform_drop/spec
tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
