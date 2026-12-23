scoreboard players set merchant.nowround order 0
title @a[tag=play.total] title ["§a下一轮开始"]
title @a[tag=play.total] subtitle ["§b新的一轮开始了"]
execute as @a[tag=play.total] at @s run particle minecraft:happy_villager ~ ~1 ~ 0.5 0.5 0.5 0 8 normal
execute as @a[tag=play.total] at @s run playsound minecraft:block.note_block.chime player @s ~ ~ ~ 0.8 1.2 1
scoreboard players set merchant.state state 2
function minecraft:merchant/during/next_player
