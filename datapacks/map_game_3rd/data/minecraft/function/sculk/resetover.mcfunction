##
## 幽匿潜行：准备结束，正式开始（刷宝石、刷随机怪物、启动计时）
##
execute unless score sculk.state state matches 2 run return 0
execute unless entity @a[team=sculk,scores={sculk.gems=0..}] run return run function minecraft:sculk/over/over
scoreboard players set sculk.state state 3
execute in minecraft:overworld run tp @a[team=sculk,scores={sculk.gems=0..}] -400 -47 193 -45 0
execute in minecraft:overworld run spawnpoint @a[team=sculk,scores={sculk.gems=0..}] -400 -47 193 -45 0
gamemode adventure @a[team=sculk,scores={sculk.gems=0..}]
scoreboard players operation sculk.time board = sculk.limit board
scoreboard players operation sculk.gem.t board = sculk.cfg.gem_interval board
scoreboard players operation sculk.mob.t board = sculk.cfg.mob_interval board

# 刷新本轮初始宝石与随机怪物
function minecraft:sculk/gem/spawn_all
function minecraft:sculk/mob/refill

title @a[team=sculk] title {bold:true,color:"aqua",text:"幽匿潜行"}
title @a[team=sculk] subtitle {text:"开始行动！",color:"yellow"}
tellraw @a[team=sculk,scores={sculk.gems=0..}] ["§e游戏开始！§b 6 个随机宝石点已刷新宝石§e，收集 3 颗后返回起点逃离！"]
execute as @a[team=sculk,scores={sculk.gems=0..}] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1.2 1
