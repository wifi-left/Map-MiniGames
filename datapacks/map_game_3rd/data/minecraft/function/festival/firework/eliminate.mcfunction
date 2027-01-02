##
## 节日游戏：元旦·烟花大战 淘汰结算（执行者 = 淘汰玩家，参考 pigfight）
## 0 血转旁观，按淘汰时剩余存活人数发放派对积分（最后 5 名 4/3/2/1，无人存活时 5）
## 淘汰后只剩 1 人（或 0 人）立即整场结算
##
execute unless entity @s[team=festival,gamemode=adventure] run return 0
gamemode spectator @s
tag @s add festival.elim
tellraw @a[team=festival] [{selector:"@s"},{text:" 被烟花击中，淘汰了！",color:"red"}]
execute at @s run playsound entity.enderman.teleport player @s ~ ~ ~ 1 0 1
clear @s
effect clear @s
function player:full_health
execute in minecraft:overworld run tp @s 27 28 -375 0 90

scoreboard players set festival.leftplayer temp 0
execute as @a[team=festival,gamemode=adventure] run scoreboard players add festival.leftplayer temp 1
execute if score festival.leftplayer temp matches 0 run function minecraft:small_games/total/win_score {score:5}
execute if score festival.leftplayer temp matches 1 run function minecraft:small_games/total/win_score {score:4}
execute if score festival.leftplayer temp matches 2 run function minecraft:small_games/total/win_score {score:3}
execute if score festival.leftplayer temp matches 3 run function minecraft:small_games/total/win_score {score:2}
execute if score festival.leftplayer temp matches 4 run function minecraft:small_games/total/win_score {score:1}
execute if score festival.leftplayer temp matches ..1 run function minecraft:festival/over/over
