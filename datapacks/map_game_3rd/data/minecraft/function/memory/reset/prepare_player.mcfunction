##
## 记忆配对：初始化一名本场玩家（保留 play 标签、计分清零、按每人轮数发放剩余轮数标签并回到旁观位置）
##
tag @s add memory.play
tag @s remove memory.clicker
tag @s remove memory.win
tag @s remove memory.tobecalc
tag @s remove memory.current
tag @s remove memory.cycle
tag @s remove memory.hasleft
tag @s remove memory.left.1
tag @s remove memory.left.2
tag @s remove memory.left.3
scoreboard players add memory.pcount board 1
scoreboard players set @s number 0
scoreboard players set @s memory.sel 0
scoreboard players set @s memory.cd 0
execute if score memory.rounds board matches 1 run tag @s add memory.left.1
execute if score memory.rounds board matches 2 run tag @s add memory.left.2
execute if score memory.rounds board matches 3 run tag @s add memory.left.3
execute if score memory.rounds board matches 1..3 run tag @s add memory.hasleft
gamemode spectator @s
clear @s
effect clear @s
function player:full_health
execute in minecraft:overworld run tp @s -452 -61 232 0 0
