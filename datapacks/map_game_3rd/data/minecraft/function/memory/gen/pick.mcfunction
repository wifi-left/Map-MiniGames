##
## 记忆配对：为当前牌对（memory.gen.idx = 1..8）随机抽取一个未使用物品池编号
## 物品与牌对一一对应，重复则递归重抽；接受后写入 pick 并把物品对象追加到 items 列表
##
scoreboard players set memory.roll board 0
execute store result score memory.roll board run random value 1..16
execute if score memory.roll board = memory.pick.1 board run return run function minecraft:memory/gen/pick
execute if score memory.roll board = memory.pick.2 board run return run function minecraft:memory/gen/pick
execute if score memory.roll board = memory.pick.3 board run return run function minecraft:memory/gen/pick
execute if score memory.roll board = memory.pick.4 board run return run function minecraft:memory/gen/pick
execute if score memory.roll board = memory.pick.5 board run return run function minecraft:memory/gen/pick
execute if score memory.roll board = memory.pick.6 board run return run function minecraft:memory/gen/pick
execute if score memory.roll board = memory.pick.7 board run return run function minecraft:memory/gen/pick
execute if score memory.roll board = memory.pick.8 board run return run function minecraft:memory/gen/pick
execute if score memory.gen.idx board matches 1 run scoreboard players operation memory.pick.1 board = memory.roll board
execute if score memory.gen.idx board matches 2 run scoreboard players operation memory.pick.2 board = memory.roll board
execute if score memory.gen.idx board matches 3 run scoreboard players operation memory.pick.3 board = memory.roll board
execute if score memory.gen.idx board matches 4 run scoreboard players operation memory.pick.4 board = memory.roll board
execute if score memory.gen.idx board matches 5 run scoreboard players operation memory.pick.5 board = memory.roll board
execute if score memory.gen.idx board matches 6 run scoreboard players operation memory.pick.6 board = memory.roll board
execute if score memory.gen.idx board matches 7 run scoreboard players operation memory.pick.7 board = memory.roll board
execute if score memory.gen.idx board matches 8 run scoreboard players operation memory.pick.8 board = memory.roll board
scoreboard players operation memory.tmp.val board = memory.roll board
execute if score memory.tmp.val board matches 1 run data modify storage memory:round cur set value {id:"minecraft:apple",count:1}
execute if score memory.tmp.val board matches 2 run data modify storage memory:round cur set value {id:"minecraft:golden_apple",count:1}
execute if score memory.tmp.val board matches 3 run data modify storage memory:round cur set value {id:"minecraft:diamond",count:1}
execute if score memory.tmp.val board matches 4 run data modify storage memory:round cur set value {id:"minecraft:iron_ingot",count:1}
execute if score memory.tmp.val board matches 5 run data modify storage memory:round cur set value {id:"minecraft:gold_ingot",count:1}
execute if score memory.tmp.val board matches 6 run data modify storage memory:round cur set value {id:"minecraft:emerald",count:1}
execute if score memory.tmp.val board matches 7 run data modify storage memory:round cur set value {id:"minecraft:feather",count:1}
execute if score memory.tmp.val board matches 8 run data modify storage memory:round cur set value {id:"minecraft:redstone",count:1}
execute if score memory.tmp.val board matches 9 run data modify storage memory:round cur set value {id:"minecraft:gunpowder",count:1}
execute if score memory.tmp.val board matches 10 run data modify storage memory:round cur set value {id:"minecraft:ender_pearl",count:1}
execute if score memory.tmp.val board matches 11 run data modify storage memory:round cur set value {id:"minecraft:bread",count:1}
execute if score memory.tmp.val board matches 12 run data modify storage memory:round cur set value {id:"minecraft:coal",count:1}
execute if score memory.tmp.val board matches 13 run data modify storage memory:round cur set value {id:"minecraft:string",count:1}
execute if score memory.tmp.val board matches 14 run data modify storage memory:round cur set value {id:"minecraft:bone",count:1}
execute if score memory.tmp.val board matches 15 run data modify storage memory:round cur set value {id:"minecraft:slime_ball",count:1}
execute if score memory.tmp.val board matches 16 run data modify storage memory:round cur set value {id:"minecraft:honey_bottle",count:1}
data modify storage memory:round items append from storage memory:round cur
scoreboard players add memory.gen.idx board 1
execute if score memory.gen.idx board matches ..8 run function minecraft:memory/gen/pick
