##
## 打地鼠：随机挑选一个空置洞口（1..16）并生成目标
## 选到已占用洞口时递归重选，最多尝试 32 次
##
scoreboard players add whack.spawn.attempts board 1
execute if score whack.spawn.attempts board matches 33.. run return 0
execute store result score whack.tmp.slot board run random value 1..16
scoreboard players set whack.tmp.occ board 1
execute if score whack.tmp.slot board matches 1 run scoreboard players operation whack.tmp.occ board = whack.slot.1.st board
execute if score whack.tmp.slot board matches 2 run scoreboard players operation whack.tmp.occ board = whack.slot.2.st board
execute if score whack.tmp.slot board matches 3 run scoreboard players operation whack.tmp.occ board = whack.slot.3.st board
execute if score whack.tmp.slot board matches 4 run scoreboard players operation whack.tmp.occ board = whack.slot.4.st board
execute if score whack.tmp.slot board matches 5 run scoreboard players operation whack.tmp.occ board = whack.slot.5.st board
execute if score whack.tmp.slot board matches 6 run scoreboard players operation whack.tmp.occ board = whack.slot.6.st board
execute if score whack.tmp.slot board matches 7 run scoreboard players operation whack.tmp.occ board = whack.slot.7.st board
execute if score whack.tmp.slot board matches 8 run scoreboard players operation whack.tmp.occ board = whack.slot.8.st board
execute if score whack.tmp.slot board matches 9 run scoreboard players operation whack.tmp.occ board = whack.slot.9.st board
execute if score whack.tmp.slot board matches 10 run scoreboard players operation whack.tmp.occ board = whack.slot.10.st board
execute if score whack.tmp.slot board matches 11 run scoreboard players operation whack.tmp.occ board = whack.slot.11.st board
execute if score whack.tmp.slot board matches 12 run scoreboard players operation whack.tmp.occ board = whack.slot.12.st board
execute if score whack.tmp.slot board matches 13 run scoreboard players operation whack.tmp.occ board = whack.slot.13.st board
execute if score whack.tmp.slot board matches 14 run scoreboard players operation whack.tmp.occ board = whack.slot.14.st board
execute if score whack.tmp.slot board matches 15 run scoreboard players operation whack.tmp.occ board = whack.slot.15.st board
execute if score whack.tmp.slot board matches 16 run scoreboard players operation whack.tmp.occ board = whack.slot.16.st board
execute if score whack.tmp.occ board matches 1 run return run function minecraft:whack/spawn/pick_slot
function minecraft:whack/spawn/random_target
