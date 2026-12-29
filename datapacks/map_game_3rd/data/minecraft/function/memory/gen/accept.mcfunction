##
## 记忆配对：接受本次掷出的牌对编号——计数 +1、写入当前槽位牌对、进入下一槽位
##
execute if score memory.roll board matches 1 run scoreboard players add memory.cnt.1 board 1
execute if score memory.roll board matches 2 run scoreboard players add memory.cnt.2 board 1
execute if score memory.roll board matches 3 run scoreboard players add memory.cnt.3 board 1
execute if score memory.roll board matches 4 run scoreboard players add memory.cnt.4 board 1
execute if score memory.roll board matches 5 run scoreboard players add memory.cnt.5 board 1
execute if score memory.roll board matches 6 run scoreboard players add memory.cnt.6 board 1
execute if score memory.roll board matches 7 run scoreboard players add memory.cnt.7 board 1
execute if score memory.roll board matches 8 run scoreboard players add memory.cnt.8 board 1
scoreboard players operation memory.tmp.i board = memory.gen.slot board
scoreboard players operation memory.tmp.val board = memory.roll board
function minecraft:memory/card/set_pair
scoreboard players add memory.gen.slot board 1
execute if score memory.gen.slot board matches ..16 run function minecraft:memory/gen/roll
