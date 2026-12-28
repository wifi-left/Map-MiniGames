##
## 盲盒拍卖会：分配初始金币、随机顺序、准备 5 秒倒计时
##
# 统计上场玩家（start 时已打上 auction.play）
scoreboard players set auction.pcount board 0
execute as @a[tag=auction.play] run scoreboard players add auction.pcount board 1
execute if score auction.pcount board matches ..1 run return run function minecraft:auction/abort

# 上场玩家回到冒险模式、站位并重置状态
gamemode adventure @a[tag=auction.play]
execute as @a[tag=auction.play] run function player:clear_effect_and_item
execute as @a[tag=auction.play] run function player:full_health
execute in minecraft:overworld run tp @a[tag=auction.play] -452 -62 376 0 0
execute in minecraft:overworld run spawnpoint @a[tag=auction.play] -452 -62 376
execute in minecraft:overworld run tp @a[team=auction,gamemode=spectator,tag=!auction.play] -452 -62 376 0 0

scoreboard players operation @a[tag=auction.play] auction.gold = auction.default_gold board
scoreboard players set @a[tag=auction.play] auction.rank 0
scoreboard players set @a[tag=auction.play] auction.wins 0
execute as @a[tag=auction.play] run scoreboard players reset @s auction.rnd
execute as @a[tag=auction.play] run scoreboard players reset @s auction.idx

# 随机轮转顺序：分配唯一 auction.idx 0..pcount-1
scoreboard players set auction.nextidx board 0
tag @a[tag=auction.play] remove auction.ordered
function minecraft:auction/order/assign
tag @a[tag=auction.play] remove auction.ordered
execute as @a[tag=auction.play] run scoreboard players reset @s auction.rnd

# 建立玩家档案（用于中途离场/掉线后仍能参与最终排名）
data modify storage auction:state players set value []
scoreboard players set auction.alloc board 0
function minecraft:auction/state/expand_players
execute as @a[tag=auction.play] run function minecraft:auction/state/init_player_entry

# 为上场玩家建立档案 marker（离场/掉线后仍参与最终排名），并强制加载档案与场地所在区块
execute in minecraft:overworld run forceload add -452 376 -452 376
execute in minecraft:overworld run kill @e[tag=auction.marker]
execute as @a[tag=auction.play] run function minecraft:auction/state/create_marker

# 展示台与准备阶段
function minecraft:auction/display/create
function minecraft:auction/display/prepare
function minecraft:auction/display/dynamic
scoreboard players set auction.state state 2
scoreboard players set auction.time board 5
scoreboard players set auction.phase_time board 0

title @a[team=auction] title {bold:true,color:"gold",text:"盲盒拍卖会"}
title @a[team=auction] subtitle ["5 秒后开始拍卖！"]
execute as @a[tag=auction.play] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
function minecraft:auction/host/open
function minecraft:auction/hud
