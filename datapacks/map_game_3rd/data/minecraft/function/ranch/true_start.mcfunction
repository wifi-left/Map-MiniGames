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
execute in minecraft:overworld as @a[team=ranch.red] run function minecraft:ranch/tp/p1_red
execute in minecraft:overworld as @a[team=ranch.blue] run function minecraft:ranch/tp/p1_blue
# 阶段一红蓝为不同队伍，天然可互相击退；同队保持关闭互伤
team modify ranch friendlyFire false
team modify ranch.red friendlyFire false
team modify ranch.blue friendlyFire false
execute as @a[team=ranch.red] run function minecraft:ranch/player/start_phase1
execute as @a[team=ranch.blue] run function minecraft:ranch/player/start_phase1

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
