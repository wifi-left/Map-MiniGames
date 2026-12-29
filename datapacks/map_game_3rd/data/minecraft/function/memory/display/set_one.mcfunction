##
## 记忆配对：刷新当前槽位（memory.loop.i）的展示物品（递归遍历 1..16）
##
scoreboard players operation memory.tmp.i board = memory.loop.i board
function minecraft:memory/card/load_pair
execute if score memory.tmp.pair board matches 1 run data modify storage memory:round cur set from storage memory:round items[0]
execute if score memory.tmp.pair board matches 2 run data modify storage memory:round cur set from storage memory:round items[1]
execute if score memory.tmp.pair board matches 3 run data modify storage memory:round cur set from storage memory:round items[2]
execute if score memory.tmp.pair board matches 4 run data modify storage memory:round cur set from storage memory:round items[3]
execute if score memory.tmp.pair board matches 5 run data modify storage memory:round cur set from storage memory:round items[4]
execute if score memory.tmp.pair board matches 6 run data modify storage memory:round cur set from storage memory:round items[5]
execute if score memory.tmp.pair board matches 7 run data modify storage memory:round cur set from storage memory:round items[6]
execute if score memory.tmp.pair board matches 8 run data modify storage memory:round cur set from storage memory:round items[7]
execute in minecraft:overworld if score memory.tmp.i board matches 1 run data modify entity @e[tag=memory.disp.1,limit=1] item set from storage memory:round cur
execute in minecraft:overworld if score memory.tmp.i board matches 2 run data modify entity @e[tag=memory.disp.2,limit=1] item set from storage memory:round cur
execute in minecraft:overworld if score memory.tmp.i board matches 3 run data modify entity @e[tag=memory.disp.3,limit=1] item set from storage memory:round cur
execute in minecraft:overworld if score memory.tmp.i board matches 4 run data modify entity @e[tag=memory.disp.4,limit=1] item set from storage memory:round cur
execute in minecraft:overworld if score memory.tmp.i board matches 5 run data modify entity @e[tag=memory.disp.5,limit=1] item set from storage memory:round cur
execute in minecraft:overworld if score memory.tmp.i board matches 6 run data modify entity @e[tag=memory.disp.6,limit=1] item set from storage memory:round cur
execute in minecraft:overworld if score memory.tmp.i board matches 7 run data modify entity @e[tag=memory.disp.7,limit=1] item set from storage memory:round cur
execute in minecraft:overworld if score memory.tmp.i board matches 8 run data modify entity @e[tag=memory.disp.8,limit=1] item set from storage memory:round cur
execute in minecraft:overworld if score memory.tmp.i board matches 9 run data modify entity @e[tag=memory.disp.9,limit=1] item set from storage memory:round cur
execute in minecraft:overworld if score memory.tmp.i board matches 10 run data modify entity @e[tag=memory.disp.10,limit=1] item set from storage memory:round cur
execute in minecraft:overworld if score memory.tmp.i board matches 11 run data modify entity @e[tag=memory.disp.11,limit=1] item set from storage memory:round cur
execute in minecraft:overworld if score memory.tmp.i board matches 12 run data modify entity @e[tag=memory.disp.12,limit=1] item set from storage memory:round cur
execute in minecraft:overworld if score memory.tmp.i board matches 13 run data modify entity @e[tag=memory.disp.13,limit=1] item set from storage memory:round cur
execute in minecraft:overworld if score memory.tmp.i board matches 14 run data modify entity @e[tag=memory.disp.14,limit=1] item set from storage memory:round cur
execute in minecraft:overworld if score memory.tmp.i board matches 15 run data modify entity @e[tag=memory.disp.15,limit=1] item set from storage memory:round cur
execute in minecraft:overworld if score memory.tmp.i board matches 16 run data modify entity @e[tag=memory.disp.16,limit=1] item set from storage memory:round cur
scoreboard players add memory.loop.i board 1
execute if score memory.loop.i board matches ..16 run function minecraft:memory/display/set_one
