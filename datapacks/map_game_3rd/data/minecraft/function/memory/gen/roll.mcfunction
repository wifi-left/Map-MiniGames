##
## 记忆配对：为当前槽位（memory.gen.slot）随机掷一个尚未满 2 张的牌对编号（1..8）
##
scoreboard players set memory.roll board 0
execute store result score memory.roll board run random value 1..8
execute if score memory.roll board matches 1 if score memory.cnt.1 board matches ..1 run return run function minecraft:memory/gen/accept
execute if score memory.roll board matches 2 if score memory.cnt.2 board matches ..1 run return run function minecraft:memory/gen/accept
execute if score memory.roll board matches 3 if score memory.cnt.3 board matches ..1 run return run function minecraft:memory/gen/accept
execute if score memory.roll board matches 4 if score memory.cnt.4 board matches ..1 run return run function minecraft:memory/gen/accept
execute if score memory.roll board matches 5 if score memory.cnt.5 board matches ..1 run return run function minecraft:memory/gen/accept
execute if score memory.roll board matches 6 if score memory.cnt.6 board matches ..1 run return run function minecraft:memory/gen/accept
execute if score memory.roll board matches 7 if score memory.cnt.7 board matches ..1 run return run function minecraft:memory/gen/accept
execute if score memory.roll board matches 8 if score memory.cnt.8 board matches ..1 run return run function minecraft:memory/gen/accept
function minecraft:memory/gen/roll
