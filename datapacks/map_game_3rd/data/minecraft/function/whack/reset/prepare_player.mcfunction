##
## 打地鼠：初始化一名本场玩家（保留 play 标签、计分清零并回到旁观位置）
##
tag @s add whack.play
tag @s remove whack.clicker
tag @s remove whack.win
tag @s remove whack.tobecalc
scoreboard players add whack.pcount board 1
scoreboard players set @s number 0
scoreboard players set @s whack.cd 0
gamemode spectator @s
clear @s
effect clear @s
function player:full_health
execute in minecraft:overworld run tp @s -452 -61 191 0 0
