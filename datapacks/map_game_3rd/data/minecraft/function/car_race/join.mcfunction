##
## 赛车：加入等候大厅
## 入口：/function car_race/join（或快捷开始「休闲类游戏」/小游戏派对）
##
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"car_race",join:"function car_race/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0

# 本场对局中的参与者再次执行 join 时不打断本场状态
execute if score car.state state matches 1..99 if entity @s[team=car.play] run return run tellraw @s ["§c赛车对局正在进行中，你已在本场对局中。"]
execute if score car.state state matches 100 run return run tellraw @s ["§c上一场正在结算，请稍候再加入。"]

team join car.wait @s
team modify car.wait friendlyFire false
team modify car.wait collisionRule never
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," §a加入了",{"bold":true,"color":"aqua","text":" 赛车"}]
title @s title {"bold":true,"color":"aqua","text":"赛车"}
title @s subtitle {"color":"yellow","text":"道具障碍竞速 · 抢先完成圈数！"}
tellraw @s ["\n ",{"bold":true,"color":"aqua","text":"赛车"},"§6：道具障碍竞速 · 赛车小游戏。\n"]
execute in parkourworld run tp @s 642.0 -49 -108.0 0 0
execute in parkourworld run spawnpoint @s 642 -49 -108 0 0
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
function player:full_health

# 清理本游戏残留标签、计分、物品与进度
tag @s remove car.finish
tag @s remove car.ranked
tag @s remove car.rank.pick
tag @s remove car.in.finish
tag @s remove car.riding
tag @s remove car.attached
tag @s remove car.picked
tag @s remove car.band.1
tag @s remove car.band.2
tag @s remove car.band.3
tag @s remove car.band.4
tag @s remove car.band.5
tag @s remove car.slow.50
tag @s remove car.slow.40
scoreboard players set @s car.cp 0
scoreboard players set @s car.finish 0
scoreboard players set @s car.rank 0
scoreboard players set @s car.boost 0
scoreboard players set @s car.shield 0
scoreboard players set @s car.slow 0
scoreboard players set @s car.uid 0
scoreboard players reset @s car.speed
scoreboard players reset @s number
advancement revoke @s only minecraft:car_race/use_return
advancement revoke @s only minecraft:car_race/use_boost
advancement revoke @s only minecraft:car_race/use_shield
advancement revoke @s only minecraft:car_race/use_trap
advancement revoke @s only minecraft:car_race/use_homing
advancement revoke @s only minecraft:car_race/use_smoke

# 对局进行中加入：自动旁观
execute if score car.state state matches 1..99 run function minecraft:car_race/spec
tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
