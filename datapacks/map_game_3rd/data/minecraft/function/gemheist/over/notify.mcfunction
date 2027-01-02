##
## 宝石大劫案：整场结算提示（执行者=本场玩家）
##
title @s title {text:"游戏结束!",color:"gold"}
title @s subtitle {text:"宝石大劫案",color:"aqua"}
tellraw @s ["\n§a§l[宝石大劫案]§r §a游戏结束！"]

## 单队获胜
execute if score gemheist.win.count board matches 1 if score gemheist.win.red board matches 1 run tellraw @s [{"text":"红队获胜！","color":"red","bold":true}]
execute if score gemheist.win.count board matches 1 if score gemheist.win.blue board matches 1 run tellraw @s [{"text":"蓝队获胜！","color":"blue","bold":true}]
execute if score gemheist.win.count board matches 1 if score gemheist.win.yellow board matches 1 run tellraw @s [{"text":"黄队获胜！","color":"yellow","bold":true}]
execute if score gemheist.win.count board matches 1 if score gemheist.win.green board matches 1 run tellraw @s [{"text":"绿队获胜！","color":"green","bold":true}]

## 平局
execute if score gemheist.win.count board matches 2.. run tellraw @s [{"text":"平局！获胜队伍：","color":"yellow","bold":true}]
execute if score gemheist.win.count board matches 2.. if score gemheist.win.red board matches 1 run tellraw @s [{"text":"  红队","color":"red","bold":true}]
execute if score gemheist.win.count board matches 2.. if score gemheist.win.blue board matches 1 run tellraw @s [{"text":"  蓝队","color":"blue","bold":true}]
execute if score gemheist.win.count board matches 2.. if score gemheist.win.yellow board matches 1 run tellraw @s [{"text":"  黄队","color":"yellow","bold":true}]
execute if score gemheist.win.count board matches 2.. if score gemheist.win.green board matches 1 run tellraw @s [{"text":"  绿队","color":"green","bold":true}]

## 本局仓库数
tellraw @s ["§7本局仓库：§c红 ",{"score":{"name":"gemheist.count.red","objective":"board"}},"§9 蓝 ",{"score":{"name":"gemheist.count.blue","objective":"board"}},"§e 黄 ",{"score":{"name":"gemheist.count.yellow","objective":"board"}},"§a 绿 ",{"score":{"name":"gemheist.count.green","objective":"board"}}]
