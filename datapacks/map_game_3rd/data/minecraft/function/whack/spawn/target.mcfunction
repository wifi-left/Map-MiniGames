##
## 打地鼠：在 whack.tmp.slot（1..16）生成 whack.tmp.type（1普通/2金色/3炸弹）指定目标
## 调用前需已设置好 whack.tmp.slot（temp）与 whack.tmp.type（board）
##
execute if score whack.tmp.slot board matches 1 run scoreboard players set whack.slot.1.st board 1
execute if score whack.tmp.slot board matches 1 run scoreboard players operation whack.slot.1.rev board = whack.cfg.target_life board
execute if score whack.tmp.slot board matches 2 run scoreboard players set whack.slot.2.st board 1
execute if score whack.tmp.slot board matches 2 run scoreboard players operation whack.slot.2.rev board = whack.cfg.target_life board
execute if score whack.tmp.slot board matches 3 run scoreboard players set whack.slot.3.st board 1
execute if score whack.tmp.slot board matches 3 run scoreboard players operation whack.slot.3.rev board = whack.cfg.target_life board
execute if score whack.tmp.slot board matches 4 run scoreboard players set whack.slot.4.st board 1
execute if score whack.tmp.slot board matches 4 run scoreboard players operation whack.slot.4.rev board = whack.cfg.target_life board
execute if score whack.tmp.slot board matches 5 run scoreboard players set whack.slot.5.st board 1
execute if score whack.tmp.slot board matches 5 run scoreboard players operation whack.slot.5.rev board = whack.cfg.target_life board
execute if score whack.tmp.slot board matches 6 run scoreboard players set whack.slot.6.st board 1
execute if score whack.tmp.slot board matches 6 run scoreboard players operation whack.slot.6.rev board = whack.cfg.target_life board
execute if score whack.tmp.slot board matches 7 run scoreboard players set whack.slot.7.st board 1
execute if score whack.tmp.slot board matches 7 run scoreboard players operation whack.slot.7.rev board = whack.cfg.target_life board
execute if score whack.tmp.slot board matches 8 run scoreboard players set whack.slot.8.st board 1
execute if score whack.tmp.slot board matches 8 run scoreboard players operation whack.slot.8.rev board = whack.cfg.target_life board
execute if score whack.tmp.slot board matches 9 run scoreboard players set whack.slot.9.st board 1
execute if score whack.tmp.slot board matches 9 run scoreboard players operation whack.slot.9.rev board = whack.cfg.target_life board
execute if score whack.tmp.slot board matches 10 run scoreboard players set whack.slot.10.st board 1
execute if score whack.tmp.slot board matches 10 run scoreboard players operation whack.slot.10.rev board = whack.cfg.target_life board
execute if score whack.tmp.slot board matches 11 run scoreboard players set whack.slot.11.st board 1
execute if score whack.tmp.slot board matches 11 run scoreboard players operation whack.slot.11.rev board = whack.cfg.target_life board
execute if score whack.tmp.slot board matches 12 run scoreboard players set whack.slot.12.st board 1
execute if score whack.tmp.slot board matches 12 run scoreboard players operation whack.slot.12.rev board = whack.cfg.target_life board
execute if score whack.tmp.slot board matches 13 run scoreboard players set whack.slot.13.st board 1
execute if score whack.tmp.slot board matches 13 run scoreboard players operation whack.slot.13.rev board = whack.cfg.target_life board
execute if score whack.tmp.slot board matches 14 run scoreboard players set whack.slot.14.st board 1
execute if score whack.tmp.slot board matches 14 run scoreboard players operation whack.slot.14.rev board = whack.cfg.target_life board
execute if score whack.tmp.slot board matches 15 run scoreboard players set whack.slot.15.st board 1
execute if score whack.tmp.slot board matches 15 run scoreboard players operation whack.slot.15.rev board = whack.cfg.target_life board
execute if score whack.tmp.slot board matches 16 run scoreboard players set whack.slot.16.st board 1
execute if score whack.tmp.slot board matches 16 run scoreboard players operation whack.slot.16.rev board = whack.cfg.target_life board
scoreboard players add whack.active board 1
function minecraft:whack/spawn/make
