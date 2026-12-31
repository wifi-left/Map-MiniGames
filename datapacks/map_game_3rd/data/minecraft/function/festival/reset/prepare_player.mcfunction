##
## 节日游戏：初始化一名本场玩家（保留 play 标签、清分并回到旁观等待位置）
##
tag @s add festival.play
tag @s remove festival.win
tag @s remove festival.tobecalc
scoreboard players add festival.pcount board 1
scoreboard players set @s number 0
gamemode spectator @s
clear @s
effect clear @s
execute in minecraft:overworld run tp @s 27 28 -375 0 90
execute in minecraft:overworld run spawnpoint @s 27 32 -375 0 0
function player:full_health
