##
## 打地鼠：准备结束，正式开始（恢复冒险模式、回到起点、启动生成节奏）
##
execute unless score whack.state state matches 2 run return 0
execute unless entity @a[team=whack,scores={whack.cd=0..}] run return run function minecraft:whack/over/over

gamemode adventure @a[team=whack,scores={whack.cd=0..}]
execute in minecraft:overworld run tp @a[team=whack,scores={whack.cd=0..}] -452 -61 191 0 0
execute as @a[team=whack,scores={whack.cd=0..}] run function player:full_health

# 初始化对局数据
scoreboard players operation whack.time board = whack.limit board
scoreboard players set whack.elapsed board 0
scoreboard players set whack.active board 0
scoreboard players set whack.spawn.timer board 0
scoreboard players set whack.spawn.attempts board 0
scoreboard players operation whack.rank.timer board = whack.cfg.rank_interval board
scoreboard players operation whack.spawn.lo board = whack.cfg.spawn_lo0 board
scoreboard players operation whack.spawn.hi board = whack.cfg.spawn_hi0 board
scoreboard players operation whack.spawn.span board = whack.spawn.hi board
scoreboard players operation whack.spawn.span board -= whack.spawn.lo board
function minecraft:whack/slot/clear_all

scoreboard players set whack.state state 3
title @a[team=whack] title {"bold":true,"color":"aqua","text":"打地鼠"}
title @a[team=whack] subtitle {"text":"开始！","color":"green"}
execute as @a[team=whack,scores={whack.cd=0..}] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1.2
