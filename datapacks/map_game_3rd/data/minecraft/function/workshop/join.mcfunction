##
## 工坊大师：加入等候大厅
## 入口：/function workshop/join（或快捷开始「休闲类游戏」/小游戏派对）
##
# 本场对局中的参与者再次执行 join 时不打断本场状态
execute if score workshop.state state matches 1..99 if entity @s[tag=workshop.session] run return run tellraw @s ["§c工坊大师对局正在进行中，你已在本场对局中。"]
execute if score workshop.state state matches 100 run return run tellraw @s ["§c上一场正在结算，请稍候再加入。"]

team join workshop @s
team modify workshop friendlyFire false
team modify workshop collisionRule never
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," §a加入了",{bold:true,color:"gold",text:"工坊大师"}]
title @s title [{bold:true,color:"gold",text:"工坊大师"}]
title @s subtitle ["接单加工 · 交付达人！"]
tellraw @s ["\n ",{bold:true,color:"gold",text:"工坊大师"},"§6：在各自由屏障围成的工坊里，按共享订单序列加工并交付目标物品！手持当前订单目标物品右键交付台即可提交（消耗 1 个并自动换下一单），不能跳单；看展示台的加工指引照着做。所有资源节点与补给箱会自动补满。默认每波 120 秒，按完成数排名（同分比最后一单用时），超过 16 人会分波次轮流上场。\n"]
execute in minecraft:overworld run tp @s -503 -45 414 0 0
execute in minecraft:overworld run spawnpoint @s -503 -45 414 0 0
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
recipe take @s *
function player:full_health

# 清理本游戏残留标签与计分项
tag @s remove workshop.session
tag @s remove workshop.wave
tag @s remove workshop.queued
tag @s remove workshop.played
tag @s remove workshop.pick
tag @s remove workshop.clicker
function workshop/group/clear_gtags
tag @s remove workshop.selftag
scoreboard players reset @s workshop.idx
scoreboard players reset @s workshop.slot
scoreboard players reset @s workshop.done
scoreboard players reset @s workshop.score
scoreboard players reset @s workshop.time
scoreboard players reset @s workshop.rank
scoreboard players reset @s workshop.q
scoreboard players reset @s workshop.cd

# 游戏进行中加入：直接排入下一波等待队列并旁观
execute if score workshop.state state matches 2..99 run function workshop/queue/add

tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
