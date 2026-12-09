##
## 密室杀手：开始游戏（15 秒倒计时，不公布身份）
##
tag @a remove killer.killer
tag @a remove killer.saver
tag @a remove killer.runner
tag @a remove killer.tobeassained
title @a[team=wait.killer] title [{"text":"密室杀手","color":"red","bold": true}]
title @a[team=wait.killer] subtitle ["\u00a7r小心！杀手也许就在你身边！"]
tellraw @a[team=wait.killer] ["\n    §6游戏将在 15s 后正式开始，身份暂不公布。\n"]
execute as @a[team=wait.killer] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
team join play.killer @a[team=wait.killer]
# 清空上一局的击杀者记录 / 派对得分（倒计时阶段就清，避免中途结束时用到旧分）
scoreboard players reset @a killer.by
scoreboard players set @a killer.points 0
tag @a remove killer.keykill

# 15 秒身份公布倒计时 bossbar
clear @a[team=play.killer]
effect clear @a[team=play.killer]
bossbar set killerever:timer players @a[team=play.killer]
bossbar set killerever:timer name "§c§l密室杀手 §r§7· §e身份公布倒计时"
bossbar set killerever:timer color yellow
bossbar set killerever:timer max 16
bossbar set killerever:timer value 16

# 地图选择：0=随机，1=Trial Chambers（旧地图），2=巨树度假村（新地图），3=雪山村庄
execute unless score killer.map state matches 0..3 run scoreboard players set killer.map state 0
scoreboard players operation killer.map.now board = killer.map state
execute if score killer.map.now board matches 0 store result score killer.map.now board run random value 1..3
execute if score killer.map.now board matches 1 run tellraw @a[team=play.killer] ["\n§b§l密室杀手 ＞ §6本次地图：§aTrial Chambers\n"]
execute if score killer.map.now board matches 2 run tellraw @a[team=play.killer] ["\n§b§l密室杀手 ＞ §6本次地图：§a巨树度假村\n"]
execute if score killer.map.now board matches 3 run tellraw @a[team=play.killer] ["\n§b§l密室杀手 ＞ §6本次地图：§a雪山村庄\n"]

# 地图重置：先移除残留 forceload，再加；cleanup 等区块加载后清理掉落物，最后移除 forceload
schedule clear minecraft:killerever/maps/cleanup
execute if score killer.map.now board matches 1 run forceload remove -281 -394 -209 -303
execute if score killer.map.now board matches 2 run forceload remove -382 -407 -284 -309
execute if score killer.map.now board matches 3 run forceload remove -422 -581 -334 -432
execute if score killer.map.now board matches 1 run forceload add -281 -394 -209 -303
execute if score killer.map.now board matches 2 run forceload add -382 -407 -284 -309
execute if score killer.map.now board matches 3 run forceload add -422 -581 -334 -432
function minecraft:killerever/maps/cleanup

spawnpoint @a[team=play.killer] -232 -60 -308
team modify play.killer friendlyFire true
scoreboard players set killer.state state 1
scoreboard players set killer.time tick 16

# 先只把玩家分散到地图，身份等到 15 秒后再分配
execute if score killer.map.now board matches 1 as @a[team=play.killer,gamemode=adventure] in overworld run function minecraft:killerever/maps/player_pos_old
execute if score killer.map.now board matches 2 as @a[team=play.killer,gamemode=adventure] in overworld run function minecraft:killerever/maps/player_pos_grove
execute if score killer.map.now board matches 3 as @a[team=play.killer,gamemode=adventure] in overworld run function minecraft:killerever/maps/player_pos_snow
