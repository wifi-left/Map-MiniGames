## 商贾传奇：嵌套随机小游戏结束并返回商贾
function minecraft:small_games/total/vote/reset_single
# 统计已玩完的嵌套小游戏数量（无可用游戏时 minigame 不为 1，不计数）
execute if score merchant.minigame state matches 1 run scoreboard players add merchant.cycle.played state 1
tellraw @a[tag=merchant.player] ["\n§e§l本轮随机小游戏结束，即将返回商贾传奇\n"]
tag @a remove merchant.no_mini
# 返回棋盘：恢复队伍标签/游戏ID/旁观模式/位置与侧边栏
team join play.total @a[tag=merchant.player]
team join play.total @a[tag=play.total]
tag @a[tag=merchant.player] add play.total
tag @a[tag=play.total] add merchant.player
scoreboard players operation @a[tag=merchant.player] globle.game = game.merchant globle.game
gamemode spectator @a[tag=merchant.player]
execute as @a[tag=merchant.player] at @s run function minecraft:merchant/player/restore_pos
scoreboard objectives setdisplay sidebar.team.black merchant.coin
# 恢复商贾等待阶段并解除嵌套上下文
scoreboard players set merchant.state state 7
scoreboard players set merchant.time board 4
scoreboard players set merchant.minigame state 2
# 返回商贾过渡粒子与音效
execute as @a[tag=play.total] at @s run particle minecraft:portal ~ ~1 ~ 0.4 0.5 0.4 0.05 20 normal
execute as @a[tag=play.total] at @s run playsound minecraft:entity.enderman.teleport player @s ~ ~ ~ 0.8 1.2 1
