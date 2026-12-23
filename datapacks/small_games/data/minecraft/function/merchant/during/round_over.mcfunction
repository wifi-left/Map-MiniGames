tellraw @a[tag=play.total] ["§c本轮结束。"]
title @a[tag=play.total] title ["§c本轮结束"]
execute as @a[tag=play.total] at @s run particle minecraft:cloud ~ ~1 ~ 0.5 0.5 0.5 0.02 12 normal
execute as @a[tag=play.total] at @s run playsound minecraft:block.note_block.bass player @s ~ ~ ~ 0.6 0.8 1
function minecraft:merchant/during/testfor_over
execute if score merchant.state state matches 1..99 run function minecraft:merchant/during/new_round
