##
## 记忆配对：按 memory.tmp.i（1..16）把 memory.tmp.val 写入对应卡牌状态 memory.card.<i>.st
##
execute if score memory.tmp.i board matches 1 run scoreboard players operation memory.card.1.st board = memory.tmp.val board
execute if score memory.tmp.i board matches 2 run scoreboard players operation memory.card.2.st board = memory.tmp.val board
execute if score memory.tmp.i board matches 3 run scoreboard players operation memory.card.3.st board = memory.tmp.val board
execute if score memory.tmp.i board matches 4 run scoreboard players operation memory.card.4.st board = memory.tmp.val board
execute if score memory.tmp.i board matches 5 run scoreboard players operation memory.card.5.st board = memory.tmp.val board
execute if score memory.tmp.i board matches 6 run scoreboard players operation memory.card.6.st board = memory.tmp.val board
execute if score memory.tmp.i board matches 7 run scoreboard players operation memory.card.7.st board = memory.tmp.val board
execute if score memory.tmp.i board matches 8 run scoreboard players operation memory.card.8.st board = memory.tmp.val board
execute if score memory.tmp.i board matches 9 run scoreboard players operation memory.card.9.st board = memory.tmp.val board
execute if score memory.tmp.i board matches 10 run scoreboard players operation memory.card.10.st board = memory.tmp.val board
execute if score memory.tmp.i board matches 11 run scoreboard players operation memory.card.11.st board = memory.tmp.val board
execute if score memory.tmp.i board matches 12 run scoreboard players operation memory.card.12.st board = memory.tmp.val board
execute if score memory.tmp.i board matches 13 run scoreboard players operation memory.card.13.st board = memory.tmp.val board
execute if score memory.tmp.i board matches 14 run scoreboard players operation memory.card.14.st board = memory.tmp.val board
execute if score memory.tmp.i board matches 15 run scoreboard players operation memory.card.15.st board = memory.tmp.val board
execute if score memory.tmp.i board matches 16 run scoreboard players operation memory.card.16.st board = memory.tmp.val board
