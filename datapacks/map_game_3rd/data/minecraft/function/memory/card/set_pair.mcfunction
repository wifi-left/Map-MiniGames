##
## 记忆配对：按 memory.tmp.i（1..16）把 memory.tmp.val 写入对应卡牌牌对编号 memory.card.<i>.pair
##
execute if score memory.tmp.i board matches 1 run scoreboard players operation memory.card.1.pair board = memory.tmp.val board
execute if score memory.tmp.i board matches 2 run scoreboard players operation memory.card.2.pair board = memory.tmp.val board
execute if score memory.tmp.i board matches 3 run scoreboard players operation memory.card.3.pair board = memory.tmp.val board
execute if score memory.tmp.i board matches 4 run scoreboard players operation memory.card.4.pair board = memory.tmp.val board
execute if score memory.tmp.i board matches 5 run scoreboard players operation memory.card.5.pair board = memory.tmp.val board
execute if score memory.tmp.i board matches 6 run scoreboard players operation memory.card.6.pair board = memory.tmp.val board
execute if score memory.tmp.i board matches 7 run scoreboard players operation memory.card.7.pair board = memory.tmp.val board
execute if score memory.tmp.i board matches 8 run scoreboard players operation memory.card.8.pair board = memory.tmp.val board
execute if score memory.tmp.i board matches 9 run scoreboard players operation memory.card.9.pair board = memory.tmp.val board
execute if score memory.tmp.i board matches 10 run scoreboard players operation memory.card.10.pair board = memory.tmp.val board
execute if score memory.tmp.i board matches 11 run scoreboard players operation memory.card.11.pair board = memory.tmp.val board
execute if score memory.tmp.i board matches 12 run scoreboard players operation memory.card.12.pair board = memory.tmp.val board
execute if score memory.tmp.i board matches 13 run scoreboard players operation memory.card.13.pair board = memory.tmp.val board
execute if score memory.tmp.i board matches 14 run scoreboard players operation memory.card.14.pair board = memory.tmp.val board
execute if score memory.tmp.i board matches 15 run scoreboard players operation memory.card.15.pair board = memory.tmp.val board
execute if score memory.tmp.i board matches 16 run scoreboard players operation memory.card.16.pair board = memory.tmp.val board
