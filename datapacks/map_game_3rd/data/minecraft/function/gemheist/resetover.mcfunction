##
## 宝石大劫案：分队、传送到基地并进入 10 秒准备倒计时
##
title @a[team=gemheist.wait] title {bold:true,color:"aqua",text:"宝石大劫案"}
title @a[team=gemheist.wait] subtitle {text:"游戏即将开始！"}
tellraw @a[team=gemheist.wait] ["\n ",{bold:true,color:"aqua",text:"宝石大劫案"},"\u00a76：抢夺中央宝石送回自家仓库，先交满 9 颗或 5 分钟内最多者获胜！\n"]

gamemode adventure @a[gamemode=spectator,team=gemheist.wait,tag=!GLOBAL.SPEC]
execute in minecraft:overworld run tp @a[gamemode=spectator,team=gemheist.wait] 673 -17 -336 0 0

scoreboard players set gemheist.player_count board 0
execute as @a[team=gemheist.wait,gamemode=adventure] run scoreboard players add gemheist.player_count board 1

scoreboard players set gemheist.enabled.red board 0
scoreboard players set gemheist.enabled.blue board 0
scoreboard players set gemheist.enabled.yellow board 0
scoreboard players set gemheist.enabled.green board 0
scoreboard players set gemheist.teams board 0

## 4 人及以上 4 队红/蓝/黄/绿
execute if score gemheist.player_count board matches 4.. run function utils:team/distribute_cmd {players:"@a[team=gemheist.wait,gamemode=adventure]",cmds:["function gemheist/team/red","function gemheist/team/blue","function gemheist/team/yellow","function gemheist/team/green"]}
execute if score gemheist.player_count board matches 4.. run scoreboard players set gemheist.teams board 4
execute if score gemheist.player_count board matches 4.. run scoreboard players set gemheist.enabled.red board 1
execute if score gemheist.player_count board matches 4.. run scoreboard players set gemheist.enabled.blue board 1
execute if score gemheist.player_count board matches 4.. run scoreboard players set gemheist.enabled.yellow board 1
execute if score gemheist.player_count board matches 4.. run scoreboard players set gemheist.enabled.green board 1

## 3 人 3 队红/蓝/绿
execute if score gemheist.player_count board matches 3 run function utils:team/distribute_cmd {players:"@a[team=gemheist.wait,gamemode=adventure]",cmds:["function gemheist/team/red","function gemheist/team/blue","function gemheist/team/green"]}
execute if score gemheist.player_count board matches 3 run scoreboard players set gemheist.teams board 3
execute if score gemheist.player_count board matches 3 run scoreboard players set gemheist.enabled.red board 1
execute if score gemheist.player_count board matches 3 run scoreboard players set gemheist.enabled.blue board 1
execute if score gemheist.player_count board matches 3 run scoreboard players set gemheist.enabled.green board 1

## 2 人 2 队红/绿（对角）
execute if score gemheist.player_count board matches 2 run function utils:team/distribute_cmd {players:"@a[team=gemheist.wait,gamemode=adventure]",cmds:["function gemheist/team/red","function gemheist/team/green"]}
execute if score gemheist.player_count board matches 2 run scoreboard players set gemheist.teams board 2
execute if score gemheist.player_count board matches 2 run scoreboard players set gemheist.enabled.red board 1
execute if score gemheist.player_count board matches 2 run scoreboard players set gemheist.enabled.green board 1

## 兜底：不足 2 人（正常不会开局）
execute if score gemheist.player_count board matches ..1 run team join gemheist.red @a[team=gemheist.wait,gamemode=adventure]
execute if score gemheist.player_count board matches ..1 run scoreboard players set gemheist.teams board 1
execute if score gemheist.player_count board matches ..1 run scoreboard players set gemheist.enabled.red board 1

## 清理状态（参与者已分队至 4 个 play 队伍）
execute as @a[team=gemheist.red] run function minecraft:gemheist/resetover/player
execute as @a[team=gemheist.blue] run function minecraft:gemheist/resetover/player
execute as @a[team=gemheist.yellow] run function minecraft:gemheist/resetover/player
execute as @a[team=gemheist.green] run function minecraft:gemheist/resetover/player

team modify gemheist.wait friendlyFire false
team modify gemheist.red friendlyFire false
team modify gemheist.blue friendlyFire false
team modify gemheist.yellow friendlyFire false
team modify gemheist.green friendlyFire false

## 传送到各自基地出生点并设置重生点
execute as @a[team=gemheist.red] in minecraft:overworld run function minecraft:gemheist/team/tp_red
execute as @a[team=gemheist.blue] in minecraft:overworld run function minecraft:gemheist/team/tp_blue
execute as @a[team=gemheist.yellow] in minecraft:overworld run function minecraft:gemheist/team/tp_yellow
execute as @a[team=gemheist.green] in minecraft:overworld run function minecraft:gemheist/team/tp_green

## 准备阶段：冻结为旁观者并 10 秒倒计时
scoreboard players set gemheist.state state 2
scoreboard players set gemheist.time board 10
scoreboard players set gemheist.spawn.t board 0
execute as @a[team=gemheist.red] run function minecraft:gemheist/resetover/notify
execute as @a[team=gemheist.blue] run function minecraft:gemheist/resetover/notify
execute as @a[team=gemheist.yellow] run function minecraft:gemheist/resetover/notify
execute as @a[team=gemheist.green] run function minecraft:gemheist/resetover/notify
