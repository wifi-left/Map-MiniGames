##
## 抢尾巴：初始化一名本场玩家（保留 play 标签、计分清零并回到旁观位）
##
tag @s add tail_tag.play
tag @s remove tail_tag.has
tag @s remove tail_tag.prot
tag @s remove tail_tag.hit.atk
tag @s remove tail_tag.hit.vic
tag @s remove tail_tag.hit.choose
tag @s remove tail_tag.tmp.atk
tag @s remove tail_tag.rank.cur
tag @s remove tail_tag.disp.done
tag @s remove tail_tag.disp.pick
scoreboard players add tail_tag.pcount board 1
tag @s remove tail_tag.win
tag @s remove tail_tag.tobecalc
scoreboard players set @s number 0
scoreboard players reset @s state
scoreboard players reset @s board
gamemode spectator @s
clear @s
effect clear @s
function player:full_health
execute in minecraft:overworld run tp @s 27 28 -314 0 90
execute in minecraft:overworld run spawnpoint @s 27 32 -314 -90 0
