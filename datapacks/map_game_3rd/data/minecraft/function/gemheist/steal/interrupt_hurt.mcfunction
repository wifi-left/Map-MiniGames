execute unless entity @s[tag=gemheist.channel] run return 0
tag @s remove gemheist.channel
scoreboard players reset @s gemheist.code
tag @s add gemheist.stealcd
scoreboard players set @s gemheist.t 20
title @s actionbar {"text":"§c受到伤害，偷取被打断！","color":"red"}
playsound minecraft:block.note_block.bass player @s ~ ~ ~ 1 1 1
