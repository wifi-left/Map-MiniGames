##
## 洞洞墙：初始化一名本场玩家（保留 play 标签、生命置 3、计分归零并回到旁观位置）
##
tag @s add hole.play
tag @s remove hole.life1
tag @s remove hole.life2
tag @s remove hole.life3
tag @s remove hole.tobecalc
tag @s remove hole.win
tag @s remove hole.out
tag @s remove hole.hit1
tag @s remove hole.hit2
tag @s remove hole.hit3
tag @s add hole.life3
scoreboard players set @s number 0
scoreboard players add hole.pcount board 1
gamemode spectator @s
clear @s
effect clear @s
function player:full_health
execute in minecraft:overworld run tp @s -726 -53 279 180 0
