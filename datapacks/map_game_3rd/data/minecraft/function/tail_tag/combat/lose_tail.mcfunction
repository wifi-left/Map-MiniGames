##
## 抢尾巴：被抢者失去尾巴并获得 2 秒保护（执行者为受害者）
##
tag @s remove tail_tag.has
tag @s add tail_tag.prot
scoreboard players operation @s board = tail_tag.cfg.prot_ticks board
title @s actionbar {"color":"red","text":"你的尾巴被抢走了！获得 2 秒保护，期间不可被再次抢夺。"}
execute at @s run playsound minecraft:entity.item.break player @s ~ ~ ~ 1 1 0.8
