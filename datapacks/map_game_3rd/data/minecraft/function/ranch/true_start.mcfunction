##
## 兽圈争霸：阶段一开始（5 秒准备倒计时结束）
##
scoreboard players set ranch.state state 3
scoreboard players set ranch.phase board 1
scoreboard players operation ranch.time board = ranch.p1.limit board
scoreboard players set ranch.captured.red board 0
scoreboard players set ranch.captured.blue board 0
scoreboard players set ranch.spawn.t board 0

## 玩家恢复冒险模式并回到队伍出生点
execute in minecraft:overworld as @a[tag=ranch.play,team=ranch.red] run function minecraft:ranch/tp/p1_red
execute in minecraft:overworld as @a[tag=ranch.play,team=ranch.blue] run function minecraft:ranch/tp/p1_blue
gamemode adventure @a[tag=ranch.play]
execute as @a[tag=ranch.play] run clear @s
execute as @a[tag=ranch.play] run effect clear @s
execute as @a[tag=ranch.play] run function player:full_health
execute as @a[tag=ranch.play] run function minecraft:ranch/items/give_weapon
execute as @a[tag=ranch.play] run function minecraft:ranch/items/give_stealth_armor
tag @a[tag=ranch.play] remove ranch.dead
tag @a[tag=ranch.play] remove ranch.protect
scoreboard players reset @a[tag=ranch.play] ranch.t
# 阶段一红蓝为不同队伍，天然可互相击退；同队保持关闭互伤
team modify ranch friendlyFire false
team modify ranch.red friendlyFire false
team modify ranch.blue friendlyFire false
effect give @a[tag=ranch.play] minecraft:resistance 2 25 true

title @a[tag=ranch.play] title {text:"阶段一开始！",color:"green",bold:true}
title @a[tag=ranch.play] subtitle {text:"把怪物击退进自家兽圈！",color:"yellow"}
execute as @a[tag=ranch.play] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 2 1

## 初始刷新 10 只怪物
function minecraft:ranch/spawn/one
function minecraft:ranch/spawn/one
function minecraft:ranch/spawn/one
function minecraft:ranch/spawn/one
function minecraft:ranch/spawn/one
function minecraft:ranch/spawn/one
function minecraft:ranch/spawn/one
function minecraft:ranch/spawn/one
function minecraft:ranch/spawn/one
function minecraft:ranch/spawn/one
function minecraft:ranch/display/phase1
