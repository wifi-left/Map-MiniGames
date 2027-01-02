##
## 幽匿潜行：检查随机怪物数量并补足到目标（玩家人数×5，最多 30）
##
scoreboard players set sculk.mob.pcnt board 0
execute as @a[team=sculk,scores={sculk.gems=0..},tag=!sculk.escaped] run scoreboard players add sculk.mob.pcnt board 1
scoreboard players operation sculk.mob.target board = sculk.mob.pcnt board
scoreboard players operation sculk.mob.target board *= sculk.cfg.mob_per_player board
execute if score sculk.mob.target board > sculk.cfg.max_mobs board run scoreboard players operation sculk.mob.target board = sculk.cfg.max_mobs board
execute store result score sculk.mob.cur board run execute if entity @e[tag=sculk.mob]
scoreboard players operation sculk.mob.need board = sculk.mob.target board
scoreboard players operation sculk.mob.need board -= sculk.mob.cur board
function minecraft:sculk/mob/spawn_loop
