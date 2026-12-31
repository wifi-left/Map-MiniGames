##
## 节日游戏（festival）：加入等候大厅
## 入口：/function festival/join（快捷开始「节日游戏」/ 小游戏派对两个节日条目）
##
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"festival",join:"function festival/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0

# 本场对局中的参与者再次执行 join 时不打断本场状态
execute if score festival.state state matches 1..99 if entity @s[tag=festival.play] run return run tellraw @s ["§c节日游戏对局正在进行中，你已在本场对局中。"]
execute if score festival.state state matches 100 run return run tellraw @s ["§c上一场正在结算，请稍候再加入。"]

team join festival @s
team modify festival friendlyFire false
team modify festival collisionRule never
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," §a加入了",{"bold":true,"color":"gold","text":"节日游戏"}]
title @s title [{"bold":true,"color":"gold","text":"节日游戏"}]
execute if score festival.mode board matches 0 run title @s subtitle ["春节·红包雨"]
execute if score festival.mode board matches 1 run title @s subtitle ["元旦·烟花大战"]
execute if score festival.mode board matches 0 run tellraw @s ["\n ",{"bold":true,"color":"gold","text":"节日游戏"},"§6：抢红包！躲炸弹！普通红包随机 +1~10 分、金色福袋随机 +5~20 分、炸弹随机 -1~-5 分（最低 0 分），限时结束按个人总分排名！\n"]
execute if score festival.mode board matches 1 run tellraw @s ["\n ",{"bold":true,"color":"gold","text":"节日游戏"},"§6：用弩发射烟花火箭互相攻击！每命中一枪固定扣 5 血，20 血 4 枪淘汰，最后存活者获胜！\n"]
execute in minecraft:overworld run tp @s 27 32 -375 -90 0
execute in minecraft:overworld run spawnpoint @s 27 32 -375 0 0
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
function player:full_health

# 清理本游戏残留标签与计分
tag @s remove festival.play
tag @s remove festival.win
tag @s remove festival.tobecalc
scoreboard players reset @s number

# 游戏进行中加入：自动旁观
execute if score festival.state state matches 1..99 run function minecraft:festival/spec
tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator

