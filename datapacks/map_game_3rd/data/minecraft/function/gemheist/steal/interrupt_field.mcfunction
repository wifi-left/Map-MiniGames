tag @s remove gemheist.channel
scoreboard players reset @s gemheist.code
tag @s add gemheist.stealcd
scoreboard players set @s gemheist.t 20
title @s actionbar {"text":"§c偷取被打断！","color":"red"}
playsound minecraft:block.note_block.bass player @s ~ ~ ~ 1 1 1
