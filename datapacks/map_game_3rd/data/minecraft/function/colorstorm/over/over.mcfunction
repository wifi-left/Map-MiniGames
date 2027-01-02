execute if score colorstorm.state state matches 100 run return 0
scoreboard players set colorstorm.state state 100

## 比较四队染色面积，找出最高占比
scoreboard players operation colorstorm.max board = colorstorm.area.red state
execute if score colorstorm.area.blue state > colorstorm.max board run scoreboard players operation colorstorm.max board = colorstorm.area.blue state
execute if score colorstorm.area.yellow state > colorstorm.max board run scoreboard players operation colorstorm.max board = colorstorm.area.yellow state
execute if score colorstorm.area.green state > colorstorm.max board run scoreboard players operation colorstorm.max board = colorstorm.area.green state

scoreboard players set colorstorm.win.count board 0
scoreboard players set colorstorm.win.red board 0
scoreboard players set colorstorm.win.blue board 0
scoreboard players set colorstorm.win.yellow board 0
scoreboard players set colorstorm.win.green board 0

scoreboard players operation colorstorm.tmp board = colorstorm.max board
scoreboard players operation colorstorm.tmp board -= colorstorm.area.red state
execute if score colorstorm.tmp board matches 0 run scoreboard players set colorstorm.win.red board 1
scoreboard players operation colorstorm.tmp board = colorstorm.max board
scoreboard players operation colorstorm.tmp board -= colorstorm.area.blue state
execute if score colorstorm.tmp board matches 0 run scoreboard players set colorstorm.win.blue board 1
scoreboard players operation colorstorm.tmp board = colorstorm.max board
scoreboard players operation colorstorm.tmp board -= colorstorm.area.yellow state
execute if score colorstorm.tmp board matches 0 run scoreboard players set colorstorm.win.yellow board 1
scoreboard players operation colorstorm.tmp board = colorstorm.max board
scoreboard players operation colorstorm.tmp board -= colorstorm.area.green state
execute if score colorstorm.tmp board matches 0 run scoreboard players set colorstorm.win.green board 1

execute if score colorstorm.win.red board matches 1 run scoreboard players add colorstorm.win.count board 1
execute if score colorstorm.win.blue board matches 1 run scoreboard players add colorstorm.win.count board 1
execute if score colorstorm.win.yellow board matches 1 run scoreboard players add colorstorm.win.count board 1
execute if score colorstorm.win.green board matches 1 run scoreboard players add colorstorm.win.count board 1

title @a[team=colorstorm] title {text:"游戏结束!",color:"gold"}
title @a[team=colorstorm] subtitle {text:"色彩风暴",color:"aqua"}
tellraw @a[team=colorstorm] ["\n§a§l[色彩风暴]§r §a游戏结束！"]

## 单队获胜
execute if score colorstorm.win.count board matches 1 if score colorstorm.win.red board matches 1 run tellraw @a[team=colorstorm] [{"text":"红队获胜！","color":"red","bold":true}]
execute if score colorstorm.win.count board matches 1 if score colorstorm.win.blue board matches 1 run tellraw @a[team=colorstorm] [{"text":"蓝队获胜！","color":"blue","bold":true}]
execute if score colorstorm.win.count board matches 1 if score colorstorm.win.yellow board matches 1 run tellraw @a[team=colorstorm] [{"text":"黄队获胜！","color":"yellow","bold":true}]
execute if score colorstorm.win.count board matches 1 if score colorstorm.win.green board matches 1 run tellraw @a[team=colorstorm] [{"text":"绿队获胜！","color":"green","bold":true}]

## 平局
execute if score colorstorm.win.count board matches 2.. run tellraw @a[team=colorstorm] [{"text":"平局！获胜颜色：","color":"yellow","bold":true}]
execute if score colorstorm.win.count board matches 2.. if score colorstorm.win.red board matches 1 run tellraw @a[team=colorstorm] [{"text":"  红队","color":"red","bold":true}]
execute if score colorstorm.win.count board matches 2.. if score colorstorm.win.blue board matches 1 run tellraw @a[team=colorstorm] [{"text":"  蓝队","color":"blue","bold":true}]
execute if score colorstorm.win.count board matches 2.. if score colorstorm.win.yellow board matches 1 run tellraw @a[team=colorstorm] [{"text":"  黄队","color":"yellow","bold":true}]
execute if score colorstorm.win.count board matches 2.. if score colorstorm.win.green board matches 1 run tellraw @a[team=colorstorm] [{"text":"  绿队","color":"green","bold":true}]

## 胜利队伍标题（平局时获胜队都显示）
execute if score colorstorm.win.red board matches 1 as @a[team=colorstorm,gamemode=adventure,scores={number=0}] run title @s title {text:"你赢了！",color:"gold"}
execute if score colorstorm.win.blue board matches 1 as @a[team=colorstorm,gamemode=adventure,scores={number=1}] run title @s title {text:"你赢了！",color:"gold"}
execute if score colorstorm.win.yellow board matches 1 as @a[team=colorstorm,gamemode=adventure,scores={number=2}] run title @s title {text:"你赢了！",color:"gold"}
execute if score colorstorm.win.green board matches 1 as @a[team=colorstorm,gamemode=adventure,scores={number=3}] run title @s title {text:"你赢了！",color:"gold"}

## 派对积分：获胜队每人 +2（仅 play.total 玩家生效）
execute if score colorstorm.win.red board matches 1 as @a[team=colorstorm,gamemode=adventure,scores={number=0}] run function minecraft:small_games/total/win_score {score:2}
execute if score colorstorm.win.blue board matches 1 as @a[team=colorstorm,gamemode=adventure,scores={number=1}] run function minecraft:small_games/total/win_score {score:2}
execute if score colorstorm.win.yellow board matches 1 as @a[team=colorstorm,gamemode=adventure,scores={number=2}] run function minecraft:small_games/total/win_score {score:2}
execute if score colorstorm.win.green board matches 1 as @a[team=colorstorm,gamemode=adventure,scores={number=3}] run function minecraft:small_games/total/win_score {score:2}

function minecraft:colorstorm/over/all
