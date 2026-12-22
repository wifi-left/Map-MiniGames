##
## 幽匿潜行：按缺口逐个在随机生成点补充怪物
##
execute if score sculk.mob.need board matches ..0 run return 0
scoreboard players remove sculk.mob.need board 1
execute store result score sculk.mob.type board run random value 1..4
execute store result score sculk.mob.rnd board run random value 0..59
function minecraft:sculk/mob/dispatch
return run function minecraft:sculk/mob/spawn_loop
