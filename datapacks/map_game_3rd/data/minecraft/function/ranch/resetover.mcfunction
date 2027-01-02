##
## 兽圈争霸：2 队自动均分、传送到阶段一出生点并开始 5 秒准备倒计时
##
title @a[team=ranch] title {bold:true,color:"aqua",text:"兽圈争霸"}
title @a[team=ranch] subtitle [{text:"游戏即将开始！",color:"yellow"}]
tellraw @a[team=ranch] ["\n ",{bold:true,color:"aqua",text:"兽圈争霸"},"§6：阶段一把怪物击退进自家兽圈捕获（蓝=绿宝石块、红=金块）；阶段二双方捕获怪在竞技场对决。\n"]

scoreboard players set ranch.player_count board 0
execute as @a[team=ranch,tag=!GLOBAL.SPEC] run scoreboard players add ranch.player_count board 1

## 2 队自动均分所有本场参与者（至少 2 人；奇数时人数差不超过 1）
function utils:team/distribute_cmd {players:"@a[team=ranch,tag=!GLOBAL.SPEC]",cmds:["function ranch/team/red","function ranch/team/blue"]}

## 传送到阶段一队伍出生点并设置重生点
execute in minecraft:overworld as @a[team=ranch.red] run function minecraft:ranch/tp/p1_red
execute in minecraft:overworld as @a[team=ranch.blue] run function minecraft:ranch/tp/p1_blue

## 清理并满血
execute as @a[team=ranch.red] run clear @s
execute as @a[team=ranch.blue] run clear @s
execute as @a[team=ranch.red] run effect clear @s
execute as @a[team=ranch.blue] run effect clear @s
execute as @a[team=ranch.red] run function player:full_health
execute as @a[team=ranch.blue] run function player:full_health

## 准备阶段：旁观模式观察出生点与兽圈位置，5 秒后开始阶段一
gamemode spectator @a[team=ranch.red]
gamemode spectator @a[team=ranch.blue]
scoreboard players set ranch.state state 2
scoreboard players set ranch.phase board 1
scoreboard players operation ranch.time board = ranch.cfg.prep_seconds board
title @a[team=ranch.red] title {bold:true,color:"aqua",text:"兽圈争霸"}
title @a[team=ranch.blue] title {bold:true,color:"aqua",text:"兽圈争霸"}
title @a[team=ranch.red] subtitle [{text:"准备中...",color:"yellow"}]
title @a[team=ranch.blue] subtitle [{text:"准备中...",color:"yellow"}]
execute as @a[team=ranch.red] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
execute as @a[team=ranch.blue] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
