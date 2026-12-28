##
## 抢尾巴：加入等候大厅
## 入口：/function tail_tag/join（或快捷开始「休闲类游戏」/小游戏派对）
##
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"tail_tag",join:"function tail_tag/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0

# 本场对局中的参与者再次执行 join 时不打断本场状态
execute if score tail_tag.state state matches 1..99 if entity @s[tag=tail_tag.play] run return run tellraw @s ["§c抢尾巴对局正在进行中，你已在本场对局中。"]
execute if score tail_tag.state state matches 100 run return run tellraw @s ["§c上一场正在结算，请稍候再加入。"]

team join tail_tag @s
team modify tail_tag friendlyFire false
team modify tail_tag collisionRule never
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," §a加入了",{"bold":true,"color":"aqua","text":" 抢尾巴"}]
title @s title [{"bold":true,"color":"aqua","text":"抢尾巴"}]
title @s subtitle ["抢走他人的尾巴！"]
tellraw @s ["\n ",{"bold":true,"color":"aqua","text":"抢尾巴"},"§6：开局所有人都有 1 条尾巴；左键攻击持尾玩家即可抢走尾巴，被抢者失去尾巴并获得 2 秒保护；持尾每秒 +1 分，限时结束时按持有尾巴累计时间排名（同分并列）！\n"]
execute in minecraft:overworld run tp @s 27 32 -314 -90 0
execute in minecraft:overworld run spawnpoint @s 27 32 -314 -90 0
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
function player:full_health

# 清理本游戏残留标签、计分与进度
tag @s remove tail_tag.play
tag @s remove tail_tag.has
tag @s remove tail_tag.prot
tag @s remove tail_tag.hit.atk
tag @s remove tail_tag.hit.vic
tag @s remove tail_tag.hit.choose
tag @s remove tail_tag.tmp.atk
tag @s remove tail_tag.rank.cur
tag @s remove tail_tag.disp.done
tag @s remove tail_tag.disp.pick
tag @s remove tail_tag.win
tag @s remove tail_tag.tobecalc
scoreboard players reset @s state
scoreboard players reset @s board
advancement revoke @s only tail_tag/hit_atk
advancement revoke @s only tail_tag/hit_vic

# 游戏进行中加入：自动旁观
execute if score tail_tag.state state matches 1..99 run function minecraft:tail_tag/spec
tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
