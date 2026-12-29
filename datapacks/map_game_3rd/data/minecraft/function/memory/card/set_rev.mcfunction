##
## 记忆配对：按 memory.tmp.i（1..16）把 memory.tmp.val 写入对应卡牌展示倒计时 memory.card.<i>.rev
##
execute if score memory.tmp.i board matches 1 run scoreboard players operation memory.card.1.rev board = memory.tmp.val board
execute if score memory.tmp.i board matches 2 run scoreboard players operation memory.card.2.rev board = memory.tmp.val board
execute if score memory.tmp.i board matches 3 run scoreboard players operation memory.card.3.rev board = memory.tmp.val board
execute if score memory.tmp.i board matches 4 run scoreboard players operation memory.card.4.rev board = memory.tmp.val board
execute if score memory.tmp.i board matches 5 run scoreboard players operation memory.card.5.rev board = memory.tmp.val board
execute if score memory.tmp.i board matches 6 run scoreboard players operation memory.card.6.rev board = memory.tmp.val board
execute if score memory.tmp.i board matches 7 run scoreboard players operation memory.card.7.rev board = memory.tmp.val board
execute if score memory.tmp.i board matches 8 run scoreboard players operation memory.card.8.rev board = memory.tmp.val board
execute if score memory.tmp.i board matches 9 run scoreboard players operation memory.card.9.rev board = memory.tmp.val board
execute if score memory.tmp.i board matches 10 run scoreboard players operation memory.card.10.rev board = memory.tmp.val board
execute if score memory.tmp.i board matches 11 run scoreboard players operation memory.card.11.rev board = memory.tmp.val board
execute if score memory.tmp.i board matches 12 run scoreboard players operation memory.card.12.rev board = memory.tmp.val board
execute if score memory.tmp.i board matches 13 run scoreboard players operation memory.card.13.rev board = memory.tmp.val board
execute if score memory.tmp.i board matches 14 run scoreboard players operation memory.card.14.rev board = memory.tmp.val board
execute if score memory.tmp.i board matches 15 run scoreboard players operation memory.card.15.rev board = memory.tmp.val board
execute if score memory.tmp.i board matches 16 run scoreboard players operation memory.card.16.rev board = memory.tmp.val board
