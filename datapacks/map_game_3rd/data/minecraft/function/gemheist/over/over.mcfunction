##
## 宝石大劫案：结算（先交满 9 颗立即胜 / 5 分钟到时按当前仓库数最多者胜 / 并列平局）
##
scoreboard players set gemheist.state state 100
function minecraft:gemheist/rules/update_counts

## 找活跃队伍中的最高仓库数
scoreboard players set gemheist.max board 0
execute if score gemheist.enabled.red board matches 1 if score gemheist.count.red board > gemheist.max board run scoreboard players operation gemheist.max board = gemheist.count.red board
execute if score gemheist.enabled.blue board matches 1 if score gemheist.count.blue board > gemheist.max board run scoreboard players operation gemheist.max board = gemheist.count.blue board
execute if score gemheist.enabled.yellow board matches 1 if score gemheist.count.yellow board > gemheist.max board run scoreboard players operation gemheist.max board = gemheist.count.yellow board
execute if score gemheist.enabled.green board matches 1 if score gemheist.count.green board > gemheist.max board run scoreboard players operation gemheist.max board = gemheist.count.green board

scoreboard players set gemheist.win.count board 0
scoreboard players set gemheist.win.red board 0
scoreboard players set gemheist.win.blue board 0
scoreboard players set gemheist.win.yellow board 0
scoreboard players set gemheist.win.green board 0

scoreboard players operation gemheist.tmp board = gemheist.max board
scoreboard players operation gemheist.tmp board -= gemheist.count.red board
execute if score gemheist.tmp board matches 0 if score gemheist.enabled.red board matches 1 run scoreboard players set gemheist.win.red board 1
scoreboard players operation gemheist.tmp board = gemheist.max board
scoreboard players operation gemheist.tmp board -= gemheist.count.blue board
execute if score gemheist.tmp board matches 0 if score gemheist.enabled.blue board matches 1 run scoreboard players set gemheist.win.blue board 1
scoreboard players operation gemheist.tmp board = gemheist.max board
scoreboard players operation gemheist.tmp board -= gemheist.count.yellow board
execute if score gemheist.tmp board matches 0 if score gemheist.enabled.yellow board matches 1 run scoreboard players set gemheist.win.yellow board 1
scoreboard players operation gemheist.tmp board = gemheist.max board
scoreboard players operation gemheist.tmp board -= gemheist.count.green board
execute if score gemheist.tmp board matches 0 if score gemheist.enabled.green board matches 1 run scoreboard players set gemheist.win.green board 1

execute if score gemheist.win.red board matches 1 run scoreboard players add gemheist.win.count board 1
execute if score gemheist.win.blue board matches 1 run scoreboard players add gemheist.win.count board 1
execute if score gemheist.win.yellow board matches 1 run scoreboard players add gemheist.win.count board 1
execute if score gemheist.win.green board matches 1 run scoreboard players add gemheist.win.count board 1

title @a[tag=gemheist.play] title {text:"游戏结束!",color:"gold"}
title @a[tag=gemheist.play] subtitle {text:"宝石大劫案",color:"aqua"}
tellraw @a[tag=gemheist.play] ["\n§a§l[宝石大劫案]§r §a游戏结束！"]

## 单队获胜
execute if score gemheist.win.count board matches 1 if score gemheist.win.red board matches 1 run tellraw @a[tag=gemheist.play] [{"text":"红队获胜！","color":"red","bold":true}]
execute if score gemheist.win.count board matches 1 if score gemheist.win.blue board matches 1 run tellraw @a[tag=gemheist.play] [{"text":"蓝队获胜！","color":"blue","bold":true}]
execute if score gemheist.win.count board matches 1 if score gemheist.win.yellow board matches 1 run tellraw @a[tag=gemheist.play] [{"text":"黄队获胜！","color":"yellow","bold":true}]
execute if score gemheist.win.count board matches 1 if score gemheist.win.green board matches 1 run tellraw @a[tag=gemheist.play] [{"text":"绿队获胜！","color":"green","bold":true}]

## 平局
execute if score gemheist.win.count board matches 2.. run tellraw @a[tag=gemheist.play] [{"text":"平局！获胜队伍：","color":"yellow","bold":true}]
execute if score gemheist.win.count board matches 2.. if score gemheist.win.red board matches 1 run tellraw @a[tag=gemheist.play] [{"text":"  红队","color":"red","bold":true}]
execute if score gemheist.win.count board matches 2.. if score gemheist.win.blue board matches 1 run tellraw @a[tag=gemheist.play] [{"text":"  蓝队","color":"blue","bold":true}]
execute if score gemheist.win.count board matches 2.. if score gemheist.win.yellow board matches 1 run tellraw @a[tag=gemheist.play] [{"text":"  黄队","color":"yellow","bold":true}]
execute if score gemheist.win.count board matches 2.. if score gemheist.win.green board matches 1 run tellraw @a[tag=gemheist.play] [{"text":"  绿队","color":"green","bold":true}]

## 本局仓库数
tellraw @a[tag=gemheist.play] ["§7本局仓库：§c红 ",{"score":{"name":"gemheist.count.red","objective":"board"}},"§9 蓝 ",{"score":{"name":"gemheist.count.blue","objective":"board"}},"§e 黄 ",{"score":{"name":"gemheist.count.yellow","objective":"board"}},"§a 绿 ",{"score":{"name":"gemheist.count.green","objective":"board"}}]

## 胜利队伍标题与派对积分
execute if score gemheist.win.red board matches 1 as @a[tag=gemheist.play,team=gemheist.red] run title @s title {text:"你赢了！",color:"gold"}
execute if score gemheist.win.blue board matches 1 as @a[tag=gemheist.play,team=gemheist.blue] run title @s title {text:"你赢了！",color:"gold"}
execute if score gemheist.win.yellow board matches 1 as @a[tag=gemheist.play,team=gemheist.yellow] run title @s title {text:"你赢了！",color:"gold"}
execute if score gemheist.win.green board matches 1 as @a[tag=gemheist.play,team=gemheist.green] run title @s title {text:"你赢了！",color:"gold"}

execute if score gemheist.win.red board matches 1 as @a[tag=gemheist.play,team=gemheist.red] run function minecraft:small_games/total/win_score {score:2}
execute if score gemheist.win.blue board matches 1 as @a[tag=gemheist.play,team=gemheist.blue] run function minecraft:small_games/total/win_score {score:2}
execute if score gemheist.win.yellow board matches 1 as @a[tag=gemheist.play,team=gemheist.yellow] run function minecraft:small_games/total/win_score {score:2}
execute if score gemheist.win.green board matches 1 as @a[tag=gemheist.play,team=gemheist.green] run function minecraft:small_games/total/win_score {score:2}

function minecraft:gemheist/over/all
