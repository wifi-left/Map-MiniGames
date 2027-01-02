## 商贾传奇：黄色羊毛事件，进入嵌套随机小游戏
# 先检查随机小游戏队列；队列耗尽表示完成一轮并重建随机池
scoreboard players set merchant.queue.wasempty board 0
scoreboard players set count.2 board 0
execute store result score count.2 board run data get storage minecraft:temp random_games.games
execute if score count.2 board matches ..0 run scoreboard players set merchant.queue.wasempty board 1
execute if score count.2 board matches ..0 in overworld run function minecraft:small_games/total/reset
execute store result score count.2 board run data get storage minecraft:temp random_games.games
execute unless score count.2 board matches 1.. run return run function minecraft:merchant/during/no_small_games
# 回到 1/N 时：上一次已开始过一轮则记完成一轮，并开始新的循环
execute if score merchant.queue.wasempty board matches 1 if score merchant.cycle.started state matches 1 run scoreboard players add merchant.cycle state 1
execute if score merchant.queue.wasempty board matches 1 run scoreboard players set merchant.cycle.started state 0
execute if score merchant.cycle.started state matches 0 run scoreboard players set merchant.cycle.started state 1
# 刷新“至少玩过一半”阈值，并在启动新一轮前检查结算（半轮达标获胜 / 完成 2 轮强制结算）
function minecraft:merchant/during/refresh_halfneed
function minecraft:merchant/during/check_cycle_over
execute if score merchant.state state matches 100 run return 1
# 冻结商贾回合并标记嵌套上下文
scoreboard players set merchant.state state 6
scoreboard players set merchant.minigame state 1
scoreboard players set gametotal state 1
function minecraft:small_games/total/vote/reset_single
data modify storage minecraft:temp total_game set value {id:0,name:"随机小游戏",prefix:"",desc:""}
# 清除上一轮嵌套结算标记，队伍/标签沿用外层 play.total
tag @a[tag=merchant.player] remove merchant.no_mini
tag @a[tag=merchant.player] add play.total
team join play.total @a[tag=merchant.player]
gamemode spectator @a[tag=merchant.player]
# 过渡标题、传送门粒子与音效
title @a[tag=play.total] title ["§a§l随机游戏"]
title @a[tag=play.total] subtitle ["§e即将在 §c3s §e后随机开始一个小游戏"]
execute as @a[tag=play.total] at @s run playsound minecraft:block.portal.trigger player @s ~ ~ ~ 0.8 1.2 1
execute as @a[tag=play.total] at @s run particle minecraft:portal ~ ~1 ~ 0.5 0.5 0.5 0.05 30 normal
tellraw @a[tag=play.total] [{text:"请注意！重复游戏模式已开启！您可能游玩到重复的游戏！",color:gray},"\n",{text:"如果您想跳过一场游戏，可以使用 ",color:gold},{text:"/trigger total.skip",click_event:{action:"run_command",command:"/trigger total.skip"},color:aqua,hover_event:{action:show_text,value:{text:"点击执行",color:gold}}},{text:" 发起跳过游戏投票。当所有玩家同意后，此游戏将被跳过。",color:gold},"\n"]
schedule function small_games/total/get_random_game 3s replace
